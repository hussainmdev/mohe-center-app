# Mohe Center

A Windows desktop app for managing repair records at a mobile phone repair shop.

This was my first paid client project. I built it for the shop owner, who uses it in his business.

## Features

- Add, edit and delete repair records (customer, device model, service, price, date)
- Search records by customer name
- Load more records as you scroll
- Share a record as an Arabic receipt image
- Password-protected sign-in

## Tech stack

- Flutter with Fluent UI
- Supabase (authentication and database)
- Riverpod, Freezed and go_router
- Inno Setup for Windows packaging

## Getting started

### Requirements

- Windows
- [Flutter](https://docs.flutter.dev/get-started/install/windows/desktop) 3.50, with Visual Studio's "Desktop development with C++" workload
- [Node.js](https://nodejs.org/), to run the Supabase CLI
- A [Supabase](https://supabase.com/) project of your own

### 1. Set up the database

1. In the Supabase dashboard, under **Authentication**, create a user with an email and a password of at least 8 characters. Then turn off new sign-ups.
2. Copy that user's ID. In the file in `supabase/migrations/`, replace every `00000000-0000-0000-0000-000000000000` with it. Only this user can read or change data.
3. Apply the schema:

   ```powershell
   npx supabase login
   npx supabase link --project-ref <your-project-ref>
   npx supabase db push
   ```

### 2. Add your settings

Copy `.env.example` to `.env` and fill in your own values:

| Name | Value |
| --- | --- |
| `SUPABASE_URL` | Your Supabase project URL |
| `SUPABASE_PUBLISHABLE_KEY` | Your project's publishable key (never the secret key) |
| `LOGIN_EMAIL` | Email of the user you created |

### 3. Run the app

```powershell
flutter pub get
.\run.bat
```

Sign in with the password of the user you created.

## Building

| Command | Result |
| --- | --- |
| `.\build.bat` | Release build in `build\windows\x64\runner\Release` |
| `.\installer.bat` | Windows installer in `build\windows\installer` (requires [Inno Setup](https://jrsoftware.org/isinfo.php)) |

## Changing the database

Add each change as a new migration instead of editing the database by hand:

```powershell
npx supabase migration new <name>
# write the SQL in the new file, then
npx supabase db push
```
