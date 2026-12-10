import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/widgets/table/table_column_config.dart';
import 'package:mohe_center/widgets/table/table_header.dart';

class CustomTable extends HookWidget {
  const CustomTable({
    super.key,
    required this.columns,
    required this.rows,
    this.isLoadingMore = false,
    this.onReachedEnd,
    this.onRowTap,
  });

  final List<Widget> rows;
  final List<TableColSpec> columns;
  final void Function()? onReachedEnd;
  final void Function(AppRecord)? onRowTap;
  final bool isLoadingMore;

  @override
  Widget build(BuildContext context) {
    final scrollController = useScrollController();
    useEffect(() {
      void onScroll() {
        const threshold = 200.0; // Adjust this value as needed
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - threshold) {
          onReachedEnd?.call();
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.0)),
      child: Column(
        children: [
          CustomTableHeader(columns: columns),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.only(bottom: 12.0),
              itemBuilder: (context, index) {
                if (index == rows.length) {
                  return const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(child: ProgressRing()),
                  );
                }
                return rows[index];
              },
              itemCount: rows.length + (isLoadingMore ? 1 : 0),
            ),
          ),
        ],
      ),
    );
  }
}
