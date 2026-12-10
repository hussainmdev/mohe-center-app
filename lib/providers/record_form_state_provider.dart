import 'package:mohe_center/state/record_form_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'record_form_state_provider.g.dart';

@riverpod
class RecordFormStateNotifier extends _$RecordFormStateNotifier {
  @override
  RecordFormState build() => const RecordFormState();

  String? _validateRequired(String value) {
    return value.trim().isEmpty ? 'This field is required' : null;
  }

  String? _validatePrice(String value) {
    if (value.trim().isEmpty) {
      return 'Price is required';
    }
    if (int.tryParse(value) == null) {
      return 'Price must be a number';
    }
    return null;
  }

  void clearCustomerError() {
    if (state.customerError == null) return;
    state = state.copyWith(customerError: null);
  }

  void clearServiceError() {
    if (state.serviceError == null) return;
    state = state.copyWith(serviceError: null);
  }

  void clearModelError() {
    if (state.modelError == null) return;
    state = state.copyWith(modelError: null);
  }

  void clearPriceError() {
    if (state.priceError == null) return;
    state = state.copyWith(priceError: null);
  }

  bool validateForSubmit({
    required String customerName,
    required String serviceType,
    required String model,
    required String price,
  }) {
    final customerError = _validateRequired(customerName);
    final serviceError = _validateRequired(serviceType);
    final modelError = _validateRequired(model);
    final priceError = _validatePrice(price);
    state = state.copyWith(
      attemptedSubmit: true,
      customerError: customerError,
      serviceError: serviceError,
      modelError: modelError,
      priceError: priceError,
    );
    return customerError == null &&
        serviceError == null &&
        modelError == null &&
        priceError == null;
  }
}
