import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_form_state.freezed.dart';

@freezed
abstract class AuthFormState with _$AuthFormState {
  const AuthFormState._();
  const factory AuthFormState({
    @Default(null) String? password,
    @Default(false) bool isLoading,
    @Default(null) String? errorMessage,
    @Default(null) String? passwordFieldError,
  }) = _AuthFormState;

}
