import 'package:fluent_ui/fluent_ui.dart';
import 'package:mohe_center/config/app_theme.dart';
import 'package:mohe_center/widgets/table/column_divider_painter.dart';

class CustomTableRow extends StatelessWidget {
  const CustomTableRow({
    super.key,
    required this.cells,
    required this.flexes,
    this.isHovered = false,
    this.isStriped = false,
  });

  /// Height of a single line row, also used to draw the empty rows.
  static const double height = 52;

  final List<int> flexes;
  final List<Widget> cells;
  final bool isHovered;
  final bool isStriped;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: ColumnDividerPainter(
        flexes: flexes,
        pixelRatio: MediaQuery.devicePixelRatioOf(context),
        textDirection: Directionality.of(context),
      ),
      child: Container(
        constraints: const BoxConstraints(minHeight: height),
        decoration: BoxDecoration(
          color: isHovered
              ? AppColors.rowHover
              : isStriped
              ? AppColors.rowStriped
              : AppColors.row,
          border: const Border(bottom: BorderSide(color: AppColors.rowBorder)),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: .stretch,
            children: List.generate(
              cells.length,
              (index) => Expanded(
                flex: flexes[index],
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  child: Column(
                    mainAxisAlignment: .center,
                    crossAxisAlignment: .stretch,
                    children: [cells[index]],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
