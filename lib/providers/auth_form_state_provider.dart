import 'package:mohe_center/config/util/result.dart';
import 'package:mohe_center/config/util/validator.dart';
import 'package:mohe_center/repos/auth_repo.dart';
import 'package:mohe_center/state/auth_form_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_form_state_provider.g.dart';

@riverpod
class AuthFormStateNotifier extends _$AuthFormStateNotifier {
  @override
  AuthFormState build() => const AuthFormState();

  void onChange(String password) {
    state = state.copyWith(
      password: password,
      passwordFieldError: Validator.validatePassword(password),
    );
  }

  void login() async {
    // Validate here too: nothing has been checked if the field was never typed in.
    final passwordError = Validator.validatePassword(state.password);
    if (passwordError != null) {
      state = state.copyWith(passwordFieldError: passwordError);
      return;
    }
    state = state.copyWith(
      isLoading: true,
      passwordFieldError: null,
      errorMessage: null,
    );
    final authRepo = ref.read(authRepoProvider);
    final result = await authRepo.login(state.password!);
    switch (result) {
      case Success():
        state = state.copyWith(isLoading: false, errorMessage: null);
        break;
      case Failure():
        state = state.copyWith(isLoading: false, errorMessage: 'Login failed');
        break;
    }
  }
}
