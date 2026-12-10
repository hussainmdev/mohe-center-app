import 'package:fluent_ui/fluent_ui.dart';
import 'package:intl/intl.dart';
import 'package:mohe_center/enums/record_action.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/widgets/record_dialog.dart';
import 'package:mohe_center/widgets/table/table.dart';
import 'package:mohe_center/widgets/table/table_column_config.dart';
import 'package:mohe_center/widgets/table/table_row.dart';

class RecordsTable extends StatelessWidget {
  const RecordsTable({
    super.key,
    required this.records,
    required this.onDelete,
    this.onEdit,
    this.isLoadingMore = false,
    this.onReachedEnd,
  });

  final List<AppRecord> records;
  final void Function()? onReachedEnd;
  final bool isLoadingMore;
  final void Function(String? id) onDelete;
  final Future<void> Function(AppRecord record)? onEdit;

  @override
  Widget build(BuildContext context) {
    Future<void> onRecordTap(AppRecord record) async {
      if (!context.mounted) return;
      final action = await RecordDetailsDialog.show(
        context: context,
        record: record,
        onDelete: onDelete,
      );
      if (!context.mounted) return;
      if (action == RecordAction.edit && onEdit != null) {
        await onEdit!(record);
      }
    }

    return CustomTable(
      columns: [
        TableColSpec(label: 'Date', flex: 1),
        TableColSpec(label: 'Price', flex: 1, alignment: .center),
        TableColSpec(label: 'Model', flex: 2, alignment: .center),
        TableColSpec(label: 'Service', flex: 2, alignment: .center),
        TableColSpec(label: 'Customer', flex: 2, alignment: .end),
      ],
      rows: List.generate(
        records.length,
        (index) => HoverButton(
          onPressed: () => onRecordTap(records[index]),
          builder: (context, states) => CustomTableRow(
            isHovered: states.isHovered,
            cells: [
              Text(DateFormat('yyyy-MM-dd').format(records[index].createdAt)),
              Text('${records[index].price} IQD', textAlign: .center),
              Text(
                records[index].deviceModel?.toUpperCase() ?? "",
                textAlign: .center,
              ),
              Text(records[index].title ?? "", textAlign: .center),
              Text(records[index].clientName ?? "", textAlign: TextAlign.end),
            ],
            flexes: [1, 1, 2, 2, 2],
          ),
        ),
      ),
      onReachedEnd: onReachedEnd,
      isLoadingMore: isLoadingMore,
      onRowTap: onRecordTap,
    );
  }
}
