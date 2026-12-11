import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:mohe_center/config/app_theme.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/widgets/table/table_column_config.dart';
import 'package:mohe_center/widgets/table/table_header.dart';
import 'package:mohe_center/widgets/table/column_divider_painter.dart';
import 'package:mohe_center/widgets/table/table_row.dart';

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
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.row,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        children: [
          CustomTableHeader(columns: columns),
          Expanded(
            child: CustomScrollView(
              controller: scrollController,
              slivers: [
                SliverList.builder(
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
                // Keeps the striped grid going below the last record.
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: CustomPaint(
                    painter: _EmptyRowsPainter(
                      startStriped: rows.length.isEven,
                    ),
                    foregroundPainter: ColumnDividerPainter(
                      flexes: [for (final column in columns) column.flex],
                      pixelRatio: MediaQuery.devicePixelRatioOf(context),
                      textDirection: Directionality.of(context),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyRowsPainter extends CustomPainter {
  _EmptyRowsPainter({required this.startStriped});

  final bool startStriped;

  @override
  void paint(Canvas canvas, Size size) {
    const height = CustomTableRow.height;
    canvas.clipRect(Offset.zero & size);
    var striped = startStriped;
    for (var y = 0.0; y < size.height; y += height) {
      canvas.drawRect(
        Rect.fromLTWH(0, y, size.width, height),
        Paint()..color = striped ? AppColors.rowStriped : AppColors.row,
      );
      canvas.drawRect(
        Rect.fromLTWH(0, y + height - 1, size.width, 1),
        Paint()..color = AppColors.rowBorder,
      );
      striped = !striped;
    }
  }

  @override
  bool shouldRepaint(_EmptyRowsPainter old) => old.startStriped != startStriped;
}
