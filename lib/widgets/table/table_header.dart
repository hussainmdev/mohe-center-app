import 'package:fluent_ui/fluent_ui.dart';
import 'package:mohe_center/widgets/table/table_column_config.dart';

class CustomTableHeader extends StatelessWidget {
  const CustomTableHeader({super.key, required this.columns});

  final List<TableColSpec> columns;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final headerBg = isDark ? const Color(0xFF1D2943) : const Color(0xFFEAF3FF);
    final headerText = isDark ? const Color(0xFFE7F0FF) : const Color(0xFF12305F);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(14.0),
            topRight: Radius.circular(14.0),
          ),
          color: headerBg,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 18.0),
          child: Row(
            children: List.generate(columns.length, (index) {
              final column = columns[index];
              return Expanded(
                flex: column.flex,
                child: Text(
                  column.label,
                  textAlign: column.alignment,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: headerText,
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}