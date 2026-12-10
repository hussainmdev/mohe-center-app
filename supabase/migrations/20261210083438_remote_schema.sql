-- Before applying: replace 00000000-0000-0000-0000-000000000000 with your
-- Supabase user ID. Only that user can read or change data.

-- Migration unit 1: schema_changes
-- Transaction mode: transactional
-- Boundary reason: default

SET check_function_bodies = false;

DROP EXTENSION IF EXISTS pg_net;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public REVOKE UPDATE ON SEQUENCES FROM anon;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public REVOKE UPDATE ON SEQUENCES FROM authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public REVOKE UPDATE ON SEQUENCES FROM service_role;

CREATE EXTENSION pg_trgm WITH SCHEMA public;

CREATE FUNCTION public.get_oldest_client_records (
  p_limit             integer                  DEFAULT 20,
  p_cursor_created_at timestamp with time zone DEFAULT NULL::timestamp WITH time zone
)
  RETURNS TABLE (
    id           uuid,
    title        text,
    client_name  text,
    created_at   timestamp with time zone,
    details      text,
    price        bigint,
    device_model text
  )
  LANGUAGE plpgsql
  AS $function$
BEGIN
    RETURN QUERY
    WITH unique_clients AS (
        -- Step 1: Alias records_view as 'rv' and qualify columns to avoid ambiguity
        SELECT DISTINCT ON (rv.client_name)
            rv.id,
            rv.title,
            rv.client_name,
            rv.created_at,
            rv.details,
            rv.price,
            rv.device_model
        FROM records_view rv
        ORDER BY rv.client_name, rv.created_at ASC
    )
    -- Step 2: Apply cursor pagination and limit
    SELECT 
        u.id,
        u.title,
        u.client_name,
        u.created_at,
        u.details,
        u.price,
        u.device_model
    FROM unique_clients u
    WHERE (p_cursor_created_at IS NULL OR u.created_at > p_cursor_created_at)
    ORDER BY u.created_at ASC
    LIMIT p_limit;
END;
$function$;

CREATE FUNCTION public.insert_record_with_client_trg()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  AS $function$DECLARE
    v_client_id uuid; -- change to integer/bigint if your IDs are serial/bigserial
BEGIN
    -- 1. Resolve client_id: use provided ID, or create a new client if NULL
    IF NEW.client_id IS NULL THEN
        -- Ensure a client name was provided
        IF NEW.name IS NULL OR trim(NEW.name) = '' THEN
            RAISE EXCEPTION 'name cannot be empty when client_id is null';
        END IF;

        -- Insert new client and grab the generated ID
        INSERT INTO public.clients (name)
        VALUES (NEW.name)
        RETURNING id INTO v_client_id;
    ELSE
        v_client_id := NEW.client_id;
    END IF;

    -- 2. Insert into the records table using the resolved client_id
    INSERT INTO public.records (
        id,
        client_id,
        title,
        device_model,
        price,
        created_at
    )
    VALUES (
        NEW.id,
        v_client_id,
        NEW.title,
        NEW.device_model,
        NEW.price,
        NEW.created_at
    );
    -- 3. Return the populated NEW record
    NEW.client_id := v_client_id;
    RETURN NEW;
END;$function$;

CREATE FUNCTION public.insert_records_view()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  AS $function$
declare
  v_client_id uuid;
begin
  select id into v_client_id
  from clients
  where name = new.client_name
  limit 1;

  if v_client_id is null then
    insert into clients (name)
    values (new.client_name)
    returning id into v_client_id;
  end if;

  new.id := coalesce(new.id, gen_random_uuid());

  insert into records (id, title, created_at, device_model, price, details, client_id)
  values (new.id, new.title, new.created_at, new.device_model, new.price, new.details, v_client_id);

  return new;
end;
$function$;

CREATE FUNCTION public.normalize_arabic (
  text_input text
)
  RETURNS text
  LANGUAGE sql
  IMMUTABLE
  AS $function$
  SELECT translate(
    regexp_replace(
      COALESCE(text_input, ''), 
      '[\u064B-\u065F\u0670\u0640]', '', 'g' -- Strips all diacritics, superscript alef, and tatweel
    ),
    'أإآٱةى',
    'ااااهي' -- Maps Alef variants to 'ا', Taa Marbuta to 'ه', and Alef Maksura to 'ي'
  );
$function$;

CREATE OR REPLACE FUNCTION public.rls_auto_enable()
  RETURNS event_trigger
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path TO 'pg_catalog'
  AS $function$
DECLARE
  cmd record;
  tbl name;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        SELECT c.relname INTO tbl FROM pg_catalog.pg_class c WHERE c.oid = cmd.objid;
        EXECUTE format('alter table if exists %I.%I enable row level security', cmd.schema_name, tbl);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$function$;

CREATE FUNCTION public.search_records_by_client_name (
  search_term text,
  page_size   integer,
  page_number integer
)
  RETURNS TABLE (
    id           uuid,
    title        text,
    client_id    uuid,
    client_name  text,
    details      text,
    device_model text,
    price        numeric,
    created_at   timestamp with time zone,
    total_count  bigint
  )
  LANGUAGE sql
  AS $function$
  SELECT 
    r.id,
    r.title,
    r.client_id,
    c.name AS client_name,
    r.details,
    r.device_model,
    r.price,
    r.created_at,
    COUNT(*) OVER() AS total_count
  FROM records r
  JOIN clients c ON c.id = r.client_id
  WHERE 
    search_term = '' 
    -- Matches normalized substring anywhere in the name
    OR normalize_arabic(c.name) ILIKE '%' || normalize_arabic(search_term) || '%'
  ORDER BY 
    -- Relevancy Priority: Matches starting from the beginning come first (Normalized)
    CASE 
      WHEN normalize_arabic(c.name) ILIKE normalize_arabic(search_term) || '%' THEN 1
      ELSE 2
    END ASC,
    -- Alphabetical sorting within those groups
    c.name ASC,          
    -- Newest records first for duplicates
    r.created_at DESC    
  LIMIT page_size
  OFFSET (page_number - 1) * page_size;
$function$;

CREATE FUNCTION public.trg_insert_record_view()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  AS $function$
DECLARE
    v_client_id uuid;
BEGIN
    -- Search for existing client ID by name
    SELECT id INTO v_client_id
    FROM public.clients
    WHERE name = NEW.name;

    -- If not found, create new client and get the ID
    IF v_client_id IS NULL THEN
        INSERT INTO public.clients (name)
        VALUES (NEW.name)
        RETURNING id INTO v_client_id;
    END IF;

    -- Insert record using that ID
    INSERT INTO public.records (
        id,
        title,
        created_at,
        device_model,
        price,
        client_id
    ) VALUES (
        COALESCE(NEW.id, gen_random_uuid()),
        NEW.title,
        COALESCE(NEW.created_at, now()),
        NEW.device_model,
        NEW.price,
        v_client_id
    )
    RETURNING id INTO NEW.id;

    NEW.client_id := v_client_id;
    RETURN NEW;
END;
$function$;

CREATE FUNCTION public.update_record (
  r_id           uuid,
  r_title        text,
  r_device_model text,
  r_price        numeric,
  r_details      text,
  r_date         timestamp without time zone,
  c_name         text
)
  RETURNS void
  LANGUAGE plpgsql
  AS $function$                                                                                                                                                                                                                     
  begin                                                                                                                                                                                                                             
    update records                                                                                                                                                                                                                  
    set title = r_title,                                                                                                                                                                                                            
        device_model = r_device_model,                                                                                                                                                                                              
        price = r_price,                                                                                                                                                                                                            
        details = r_details,                                                                                                                                                                                                        
        created_at = r_date                                                                                                                                                                                                         
    where id = r_id;                                                                                                                                                                                                                
                                                                                                                                                                                                                                    
    if not found then                                                                                                                                                                                                               
      raise exception 'Record was not updated';                                                                                                                                                                                     
    end if;                                                                                                                                                                                                                         
                                                                                                                                                                                                                                    
    update clients                                                                                                                                                                                                                  
    set name = c_name                                                                                                                                                                                                               
    from records                                                                                                                                                                                                                    
    where clients.id = records.client_id                                                                                                                                                                                            
      and records.id = r_id;                                                                                                                                                                                                        
  end;                                                                                                                                                                                                                              
  $function$;

CREATE TABLE public.clients (
  id         uuid                     DEFAULT gen_random_uuid() NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  name       text                     NOT NULL
);

ALTER TABLE public.clients
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.clients
  ADD CONSTRAINT clients_name_key UNIQUE (name);

ALTER TABLE public.clients
  ADD CONSTRAINT clients_pkey PRIMARY KEY (id);

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.clients TO anon;

GRANT ALL ON public.clients TO authenticated;

GRANT ALL ON public.clients TO service_role;

CREATE INDEX clients_name_trgm_idx ON public.clients USING gin (name public.gin_trgm_ops);

CREATE POLICY "only admin can accsess" ON public.clients
  TO authenticated
  USING ((auth.uid() = '00000000-0000-0000-0000-000000000000'::uuid))
  WITH CHECK ((auth.uid() = '00000000-0000-0000-0000-000000000000'::uuid));

CREATE TABLE public.records (
  id           uuid                     DEFAULT gen_random_uuid() NOT NULL,
  created_at   timestamp with time zone DEFAULT now() NOT NULL,
  title        text                     NOT NULL,
  client_id    uuid                     NOT NULL,
  price        bigint                   NOT NULL,
  device_model text                     NOT NULL,
  details      text
);

ALTER TABLE public.records
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.records
  ADD CONSTRAINT records_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.records
  ADD CONSTRAINT records_pkey PRIMARY KEY (id);

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.records TO anon;

GRANT ALL ON public.records TO authenticated;

GRANT ALL ON public.records TO service_role;

CREATE INDEX idx_records_client_id ON public.records (client_id);

CREATE INDEX idx_records_client_created ON public.records (client_id, created_at DESC);

CREATE POLICY "only admin can access" ON public.records
  TO authenticated
  USING ((auth.uid() = '00000000-0000-0000-0000-000000000000'::uuid))
  WITH CHECK ((auth.uid() = '00000000-0000-0000-0000-000000000000'::uuid));

CREATE VIEW public.records_view WITH (security_invoker=true) AS SELECT r.id,
    r.title,
    r.created_at,
    r.device_model,
    r.price,
    r.details,
    c.name AS client_name
   FROM (public.records r
     JOIN public.clients c ON ((c.id = r.client_id)));

CREATE TRIGGER trg_insert_records_view
  INSTEAD OF INSERT ON public.records_view
  FOR EACH ROW
  EXECUTE FUNCTION public.insert_records_view();

GRANT MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE ON public.records_view TO anon;

GRANT ALL ON public.records_view TO authenticated;

GRANT ALL ON public.records_view TO service_role;

CREATE VIEW public.v_client_summaries WITH (security_invoker=true) AS SELECT c.id AS client_id,
    c.name AS client_name,
    count(r.id) AS total_records,
    max(r.created_at) AS last_record_date,
    c.created_at
   FROM (public.clients c
     LEFT JOIN public.records r ON ((r.client_id = c.id)))
  GROUP BY c.id, c.name;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.v_client_summaries TO anon;

GRANT MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE ON public.v_client_summaries TO authenticated;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.v_client_summaries TO service_role;

DROP EVENT TRIGGER IF EXISTS ensure_rls;

CREATE EVENT TRIGGER ensure_rls
  ON ddl_command_end
  WHEN TAG IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
  EXECUTE FUNCTION public.rls_auto_enable();
