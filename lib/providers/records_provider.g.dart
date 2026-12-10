// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'records_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Records)
final recordsProvider = RecordsProvider._();

final class RecordsProvider extends $NotifierProvider<Records, RecordsState> {
  RecordsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordsHash();

  @$internal
  @override
  Records create() => Records();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordsState>(value),
    );
  }
}

String _$recordsHash() => r'de1a308b52ed3c08f16945ce3c84f245424488f7';

abstract class _$Records extends $Notifier<RecordsState> {
  RecordsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RecordsState, RecordsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RecordsState, RecordsState>,
              RecordsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
