import 'package:fluent_ui/fluent_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mohe_center/enums/record_action.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/widgets/offscreen_record_exporter.dart';
import 'package:mohe_center/widgets/detail_tile.dart';

class RecordDetailsDialog extends StatelessWidget {
  final AppRecord record;
  final void Function(String?) onDelete;

  const RecordDetailsDialog({
    super.key,
    required this.record,
    required this.onDelete,
  });

  static Future<RecordAction?> show({
    required BuildContext context,
    required AppRecord record,
    required void Function(String?) onDelete,
  }) {
    return showDialog<RecordAction>(
      context: context,
      builder: (context) =>
          RecordDetailsDialog(record: record, onDelete: onDelete),
    );
  }

  Future<bool?> _confirmDelete(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      builder: (ctx) => ContentDialog(
        title: const Text('Confirm delete'),
        content: const Text(
          'Are you sure you want to permanently delete this record?',
        ),
        actions: [
          FilledButton(
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.pressed)) {
                  return Colors.red.withValues(alpha: 0.7);
                }
                if (states.contains(WidgetState.hovered)) {
                  return Colors.red.withValues(alpha: 0.85);
                }
                return Colors.red;
              }),
            ),
            child: const Text('Delete'),
            onPressed: () => context.pop(true),
          ),
          Button(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateFormatter = DateFormat('yyyy/MM/dd - hh:mm a');

    void delete() async {
      final confirmed = await _confirmDelete(context);
      if (confirmed == true) {
        onDelete(record.id);
      }
      if (!context.mounted) return;
      context.pop();
    }

    return ContentDialog(
      constraints: const BoxConstraints(minWidth: 360, maxWidth: 760),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Align(alignment: .centerStart, child: OffscreenRecordExporter(record: record))),
          Align(alignment: .center, child: Text(record.clientName ?? 'Client record')),
          const Spacer()
        ],
      ),
      content: SingleChildScrollView(
        child: LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 10.0;
            final tileWidth = (constraints.maxWidth - spacing) / 2;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                SizedBox(
                  width: tileWidth,
                  child: DetailTile(
                    icon: FluentIcons.repair,
                    label: 'Service',
                    value: record.title ?? "",
                  ),
                ),
                if (record.details != null && record.details!.trim().isNotEmpty)
                  SizedBox(
                    width: tileWidth,
                    child: DetailTile(
                      icon: FluentIcons.document,
                      label: 'Details',
                      value: record.details!,
                    ),
                  ),
                SizedBox(
                  width: tileWidth,
                  child: DetailTile(
                    icon: FluentIcons.cell_phone,
                    label: 'Device model',
                    value: record.deviceModel?.toUpperCase() ?? "",
                  ),
                ),
                SizedBox(
                  width: tileWidth,
                  child: DetailTile(
                    icon: FluentIcons.money,
                    label: 'Price',
                    value: '${record.price}',
                    highlight: true,
                    isMonospace: true,
                  ),
                ),
                SizedBox(
                  width: tileWidth,
                  child: DetailTile(
                    icon: FluentIcons.date_time,
                    label: 'Date',
                    value: dateFormatter.format(record.createdAt.toLocal()),
                    isMonospace: true,
                  ),
                ),
              ],
            );
          },
        ),
      ),
      actions: [
        FilledButton(
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(FluentIcons.edit, size: 14),
              SizedBox(width: 6),
              Text('Edit'),
            ],
          ),
          onPressed: () => Navigator.of(context).pop(RecordAction.edit),
        ),
        Button(
          style: ButtonStyle(
            foregroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.pressed)) {
                return Colors.red.withValues(alpha: 0.8);
              }
              return Colors.red;
            }),
          ),
          onPressed: delete,
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(FluentIcons.delete, size: 14),
              SizedBox(width: 6),
              Text('Delete'),
            ],
          ),
        ),
        Button(
          child: const Text('Close'),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
