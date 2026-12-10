// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_form_state_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AuthFormStateNotifier)
final authFormStateProvider = AuthFormStateNotifierProvider._();

final class AuthFormStateNotifierProvider
    extends $NotifierProvider<AuthFormStateNotifier, AuthFormState> {
  AuthFormStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authFormStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authFormStateNotifierHash();

  @$internal
  @override
  AuthFormStateNotifier create() => AuthFormStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthFormState>(value),
    );
  }
}

String _$authFormStateNotifierHash() =>
    r'e96098eae367ea69833bc6de531b963018bd7623';

abstract class _$AuthFormStateNotifier extends $Notifier<AuthFormState> {
  AuthFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AuthFormState, AuthFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthFormState, AuthFormState>,
              AuthFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
