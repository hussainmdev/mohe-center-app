// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_form_state_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RecordFormStateNotifier)
final recordFormStateProvider = RecordFormStateNotifierProvider._();

final class RecordFormStateNotifierProvider
    extends $NotifierProvider<RecordFormStateNotifier, RecordFormState> {
  RecordFormStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordFormStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordFormStateNotifierHash();

  @$internal
  @override
  RecordFormStateNotifier create() => RecordFormStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordFormState>(value),
    );
  }
}

String _$recordFormStateNotifierHash() =>
    r'a0ae7f3981efdc9123f05644b56afa3941feb6e1';

abstract class _$RecordFormStateNotifier extends $Notifier<RecordFormState> {
  RecordFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RecordFormState, RecordFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RecordFormState, RecordFormState>,
              RecordFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
