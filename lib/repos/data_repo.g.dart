// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dataRepo)
final dataRepoProvider = DataRepoProvider._();

final class DataRepoProvider
    extends $FunctionalProvider<DataRepo, DataRepo, DataRepo>
    with $Provider<DataRepo> {
  DataRepoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dataRepoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dataRepoHash();

  @$internal
  @override
  $ProviderElement<DataRepo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DataRepo create(Ref ref) {
    return dataRepo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DataRepo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DataRepo>(value),
    );
  }
}

String _$dataRepoHash() => r'af8e75b3fabaf41fc94de9896fb864b315b351a7';
