import 'package:fluent_ui/fluent_ui.dart';
import 'package:intl/intl.dart';
import 'package:mohe_center/enums/record_action.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/widgets/dialogs/record_details_dialog.dart';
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
        TableColSpec(label: 'Date', flex: 2),
        TableColSpec(label: 'Price', flex: 2, alignment: .center),
        TableColSpec(label: 'Model', flex: 4, alignment: .center),
        TableColSpec(label: 'Service', flex: 4, alignment: .center),
        TableColSpec(label: 'Customer', flex: 4, alignment: .end),
        TableColSpec(label: '#', flex: 1, alignment: .center),
      ],
      rows: List.generate(
        records.length,
        (index) => HoverButton(
          onPressed: () => onRecordTap(records[index]),
          builder: (context, states) => CustomTableRow(
            isHovered: states.isHovered,
            isStriped: index.isEven,
            cells: [
              Text(DateFormat('yyyy-MM-dd').format(records[index].createdAt)),
              Text('${records[index].price} IQD', textAlign: .center),
              Text(
                records[index].deviceModel?.toUpperCase() ?? "",
                textAlign: .center,
              ),
              Text(records[index].title ?? "", textAlign: .center),
              Text(records[index].clientName ?? "", textAlign: TextAlign.end),
              Text('${index + 1}', textAlign: .center),
            ],
            flexes: [2, 2, 4, 4, 4, 1],
          ),
        ),
      ),
      onReachedEnd: onReachedEnd,
      isLoadingMore: isLoadingMore,
      onRowTap: onRecordTap,
    );
  }
}
