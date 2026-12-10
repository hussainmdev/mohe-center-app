import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/providers/record_form_state_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mohe_center/widgets/date_picker/date_picker.dart';
import 'package:uuid/uuid.dart';

class UpperCaseTextFormatter extends TextInputFormatter {
  const UpperCaseTextFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final transformed = newValue.text.toUpperCase();
    return TextEditingValue(
      text: transformed,
      selection: TextSelection.collapsed(offset: transformed.length),
      composing: TextRange.empty,
    );
  }
}

Future<AppRecord?> showAddRecordDialog(
  BuildContext context, {
  AppRecord? initialRecord,
}) {
  return showDialog<AppRecord?>(
    context: context,
    builder: (context) => RecordFluentDialog(record: initialRecord),
  );
}

class RecordFluentDialog extends HookConsumerWidget {
  final AppRecord? record;

  const RecordFluentDialog({super.key, this.record});

  static const List<String> _modelSuggestions = [
    'SAMSUNG_A',
    'SAMSUNG_M',
    'SAMSUNG_S',
    'INFINIX_',
    'HONOR_',
    'TECNO_',
    'OPPO_',
    'ITEL_',
    'REALME_',
    'POCO_',
    'REDMI_',
    'ZTE_',
    'IPHONE_',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modelController = useTextEditingController(
      text: record?.deviceModel ?? '',
    );
    final clientController = useTextEditingController(
      text: record?.clientName ?? '',
    );
    final priceController = useTextEditingController(
      text: record?.price.toString() ?? '',
    );
    final titleController = useTextEditingController(text: record?.title ?? '');
    final detailsController = useTextEditingController(
      text: record?.details ?? '',
    );
    final pickedDate = useState<DateTime>(record?.createdAt ?? DateTime.now());
    final modelFocusNode = useFocusNode();
    final modelKey = useMemoized(
      () => GlobalKey<AutoSuggestBoxState<String>>(),
    );
    useEffect(() {
      void onFocusChange() {
        if (modelFocusNode.hasFocus) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            modelKey.currentState?.showOverlay();
          });
        }
      }

      modelFocusNode.addListener(onFocusChange);
      return () => modelFocusNode.removeListener(onFocusChange);
    }, [modelFocusNode]);
    final isEditing = record != null;
    final formState = ref.watch(recordFormStateProvider);
    final customerError = formState.customerError;
    final serviceError = formState.serviceError;
    final modelError = formState.modelError;
    final priceError = formState.priceError;

    const uuid = Uuid();
    return ContentDialog(
      title: Text(isEditing ? 'Edit' : 'Add'),
      constraints: const BoxConstraints(maxWidth: 760),
      content: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 12.0;
          final columnWidth = (constraints.maxWidth - spacing) / 2;
          return Wrap(
            spacing: spacing,
            runSpacing: 14,
            children: [
              SizedBox(
                width: columnWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Customer name'),
                    const SizedBox(height: 6),
                    TextBox(
                      controller: clientController,
                      onChanged: (_) {
                        ref
                            .read(recordFormStateProvider.notifier)
                            .clearCustomerError();
                      },
                    ),
                    if (customerError != null) ...[
                      const SizedBox(height: 6),
                      Text(customerError, style: TextStyle(color: Colors.red)),
                    ],
                  ],
                ),
              ),
              SizedBox(
                width: columnWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Service type'),
                    const SizedBox(height: 6),
                    TextBox(
                      controller: titleController,
                      onChanged: (_) {
                        ref
                            .read(recordFormStateProvider.notifier)
                            .clearServiceError();
                      },
                    ),
                    if (serviceError != null) ...[
                      const SizedBox(height: 6),
                      Text(serviceError, style: TextStyle(color: Colors.red)),
                    ],
                  ],
                ),
              ),
              SizedBox(
                width: columnWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Model'),
                    const SizedBox(height: 6),
                    AutoSuggestBox<String>(
                      key: modelKey,
                      items: _modelSuggestions
                          .map(
                            (model) => AutoSuggestBoxItem<String>(
                              value: model,
                              label: model,
                            ),
                          )
                          .toList(),
                      controller: modelController,
                      focusNode: modelFocusNode,
                      inputFormatters: [const UpperCaseTextFormatter()],
                      onSelected: (_) {
                        // fluent_ui unfocuses right after this callback. A
                        // microtask runs before the focus change is applied,
                        // so re-requesting focus cancels it with no flicker.
                        Future.microtask(() {
                          if (modelFocusNode.canRequestFocus) {
                            modelFocusNode.requestFocus();
                          }
                        });
                      },
                      onChanged: (_, _) {
                        ref
                            .read(recordFormStateProvider.notifier)
                            .clearModelError();
                      },
                    ),
                    if (modelError != null) ...[
                      const SizedBox(height: 6),
                      Text(modelError, style: TextStyle(color: Colors.red)),
                    ],
                  ],
                ),
              ),
              SizedBox(
                width: columnWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Price'),
                    const SizedBox(height: 6),
                    TextBox(
                      controller: priceController,
                      keyboardType: const TextInputType.numberWithOptions(),
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) {
                        ref
                            .read(recordFormStateProvider.notifier)
                            .clearPriceError();
                      },
                    ),
                    if (priceError != null) ...[
                      const SizedBox(height: 6),
                      Text(priceError, style: TextStyle(color: Colors.red)),
                    ],
                  ],
                ),
              ),
              Container(
                alignment: .center,
                width: .infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BoxedDatePicker(
                      selectedDate: pickedDate.value,
                      onChanged: (date) => pickedDate.value = date,
                    ),
                  ],
                ),
              ),
              if (isEditing && record?.details != null)
                SizedBox(
                  width: columnWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Details'),
                      const SizedBox(height: 6),
                      TextBox(
                        controller: detailsController,
                        minLines: 3,
                        maxLines: 5,
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
      actions: [
        FilledButton(
          child: const Text('Save'),
          onPressed: () {
            final isValid = ref
                .read(recordFormStateProvider.notifier)
                .validateForSubmit(
                  customerName: clientController.text,
                  serviceType: titleController.text,
                  model: modelController.text,
                  price: priceController.text,
                );
            if (!isValid) return;
            final details = detailsController.text.trim();
            final price = int.parse(priceController.text);
            final recordToSave = record == null
                ? AppRecord(
                    id: uuid.v4(),
                    title: titleController.text.trim(),
                    clientName: clientController.text.trim(),
                    deviceModel: modelController.text.trim(),
                    price: price,
                    createdAt: pickedDate.value,
                    details: details.isEmpty ? null : details,
                  )
                : record!.copyWith(
                    title: titleController.text.trim(),
                    clientName: clientController.text.trim(),
                    deviceModel: modelController.text.trim(),
                    price: price,
                    details: details.isEmpty ? null : details,
                    createdAt: pickedDate.value,
                  );
            context.pop(recordToSave);
          },
        ),
        OutlinedButton(
          child: const Text('Cancel'),
          onPressed: () => context.pop(),
        ),
      ],
    );
  }
}
