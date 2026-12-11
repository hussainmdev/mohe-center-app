import 'package:fluent_ui/fluent_ui.dart';
import 'package:mohe_center/config/app_theme.dart';
import 'package:mohe_center/widgets/table/table_column_config.dart';
import 'package:mohe_center/widgets/table/column_divider_painter.dart';

class CustomTableHeader extends StatelessWidget {
  const CustomTableHeader({super.key, required this.columns});

  final List<TableColSpec> columns;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: CustomPaint(
        foregroundPainter: ColumnDividerPainter(
          flexes: [for (final column in columns) column.flex],
          pixelRatio: MediaQuery.devicePixelRatioOf(context),
          textDirection: TextDirection.ltr,
        ),
        child: Container(
          height: 48,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFCBD9FF), AppColors.tableHeader],
            ),
            border: Border(bottom: BorderSide(color: AppColors.tableDivider)),
          ),
          child: Row(
            children: [
              for (final column in columns)
                Expanded(
                  flex: column.flex,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      column.label,
                      textAlign: column.alignment,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
