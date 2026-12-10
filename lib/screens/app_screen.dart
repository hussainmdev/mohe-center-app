import 'package:fluent_ui/fluent_ui.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({
    super.key,
    required this.buttonTitle,
    required this.onButtonPressed,
    required this.searchFieldHint,
    required this.onSearchChanged,
    required this.table,
  });

  final String buttonTitle;
  final void Function() onButtonPressed;
  final void Function(String query) onSearchChanged;
  final String searchFieldHint;
  final Widget table;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final sidebarBlue = const Color(0xFF0E2F5E);
    final sidebarLight = const Color(0xFF1B4B8B);
    final panelFill = isDark ? const Color(0xFF171D2D) : theme.cardColor;
    final borderSoft = isDark ? const Color(0xFF2F3B58) : const Color(0xFFE1DCF9);
    final searchFill = Colors.white.withValues(alpha: 0.08);
    final searchBorder = Colors.white.withValues(alpha: 0.2);
    final addButtonBg = const Color(0xFFF2F7FF);
    final addButtonText = sidebarBlue;

    return ScaffoldPage(
      padding: EdgeInsets.zero,
    content: DecoratedBox(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 24.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14.0),
              decoration: BoxDecoration(
                color: sidebarBlue,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18.0),
                  topRight: Radius.circular(18.0),
                  bottomLeft: Radius.circular(18.0),
                  bottomRight: Radius.circular(18.0),
                ),
                boxShadow: [
                  BoxShadow(
                    color: sidebarBlue.withValues(alpha: 0.28),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextBox(
                      placeholder: searchFieldHint,
                      placeholderStyle: const TextStyle(color: Color(0xFFEAF3FF)),
                      prefix: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(FluentIcons.search, color: Color(0xFFEAF3FF)),
                      ),
                      decoration: WidgetStatePropertyAll(
                        BoxDecoration(
                          color: searchFill,
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(color: searchBorder),
                        ),
                      ),
                      onChanged: onSearchChanged,
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  FilledButton(
                    style: ButtonStyle(
                      padding: const WidgetStatePropertyAll(
                        EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      backgroundColor: WidgetStatePropertyAll(addButtonBg),
                      foregroundColor: WidgetStatePropertyAll(addButtonText),
                      shadowColor: WidgetStatePropertyAll(sidebarLight.withValues(alpha: 0.18)),
                    ),
                    onPressed: onButtonPressed,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          buttonTitle,
                          style: const TextStyle(
                            color: Color(0xFF0E2F5E),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        const Icon(FluentIcons.add, color: Color(0xFF0E2F5E)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: Container(
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                  color: panelFill,
                  borderRadius: BorderRadius.circular(18.0),
                  border: Border.all(
                    color: borderSoft,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: sidebarBlue.withValues(alpha: isDark ? 0.12 : 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: table,
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
