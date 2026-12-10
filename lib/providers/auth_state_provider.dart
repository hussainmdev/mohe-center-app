import 'dart:async';

import 'package:mohe_center/providers/supabase_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_state_provider.g.dart';

@Riverpod(keepAlive: true)
class AuthState extends _$AuthState {
  StreamSubscription? _subscription;
  @override
  String? build() {
    ref.onDispose(() {
      _subscription?.cancel();
    });
    final client = ref.watch(supabaseClientProvider);
    _subscription = client.auth.onAuthStateChange.listen(
      (event) {
        if (event.session != null) {
          state = event.session!.user.id;
        } else {
          state = null;
        }
      },
    );
    return null;
  }
}
