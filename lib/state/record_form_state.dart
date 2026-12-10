import 'package:freezed_annotation/freezed_annotation.dart';

part 'record_form_state.freezed.dart';

@freezed
abstract class RecordFormState with _$RecordFormState {
  const RecordFormState._();

  const factory RecordFormState({
    @Default(false) bool attemptedSubmit,
    @Default(null) String? customerError,
    @Default(null) String? serviceError,
    @Default(null) String? modelError,
    @Default(null) String? priceError,
  }) = _RecordFormState;
}
