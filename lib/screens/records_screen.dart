import 'package:fluent_ui/fluent_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/providers/records_provider.dart';
import 'package:mohe_center/screens/app_screen.dart';
import 'package:mohe_center/widgets/dialogs/add_record_dialog.dart';
import 'package:mohe_center/widgets/table/records_table.dart';

class RecordsScreen extends ConsumerWidget {
  const RecordsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    VoidCallback? closeCallback;
    ref.listen(recordsProvider.select((state) => state.errorMessage), (_, next) {
      closeCallback?.call();
      closeCallback = null;
      displayInfoBar(
        context,
        builder: (context, close) {
          closeCallback = close;
          return InfoBar.error(
            content: Text(next ?? "An error occurred"),
            onClose: close, title: const Text("Error"),
          );
        },
        duration: const Duration(seconds: 5),
      );
    });
    final state = ref.watch(recordsProvider);
    final records = state.activeRecords;
    final isLoading = state.isLoading;

    void addRecord(AppRecord record) {
      ref.read(recordsProvider.notifier).insertRecord(record);
    }
    
    void onSearchChanged(String query){
      ref.read(recordsProvider.notifier).searchRecordsByClientName(query);
    }

    void fetchMore() {
      ref.read(recordsProvider.notifier).fetchMore();
    }

    void onDelete(String? id) {
      if (id == null) return;
      ref.read(recordsProvider.notifier).deleteRecord(id);
    }

    Future<void> handleEdit(AppRecord record) async {
      final updatedRecord = await showAddRecordDialog(
        context,
        initialRecord: record,
      );
      if (updatedRecord != null) {
        await ref.read(recordsProvider.notifier).updateRecord(updatedRecord);
      }
    }

    return AppScreen(
      title: 'مركز مهيمن لصيانة الموبايل',
      buttonTitle: 'Add new record',
      onButtonPressed: () async {
        if (!context.mounted) return;
        final record = await showAddRecordDialog(context);
        if (record != null) addRecord(record);
      },
      searchFieldHint: 'Search...',
      table: RecordsTable(
        records: records,
        onDelete: onDelete,
        onEdit: handleEdit,
        onReachedEnd: fetchMore,
        isLoadingMore: isLoading,
      ),
      onSearchChanged: onSearchChanged,
    );
  }
}
