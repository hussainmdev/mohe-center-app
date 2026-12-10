import 'package:mohe_center/config/env.dart';
import 'package:mohe_center/config/util/result.dart';
import 'package:mohe_center/providers/supabase_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_repo.g.dart';

@riverpod
AuthRepo authRepo(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return AuthRepo(client.auth);
}

class AuthRepo {
  final GoTrueClient _client;

  AuthRepo(this._client);

  Future<Result<void, Object?>> login(String password) async {
    try {
      await _client.signInWithPassword(
        email: Env.loginEmail,
        password: password,
      );
      return const Success(null);
    } catch (e) {
      return const Failure('Login failed');
    }
  }

  void logOut(){
    _client.signOut();
  }
}
