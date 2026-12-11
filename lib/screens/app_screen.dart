import 'package:fluent_ui/fluent_ui.dart';
import 'package:mohe_center/config/app_theme.dart';
import 'package:mohe_center/widgets/header/header_add_button.dart';
import 'package:mohe_center/widgets/header/header_search_box.dart';
import 'package:mohe_center/widgets/header/header_title.dart';
import 'package:mohe_center/widgets/window/window_frame.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({
    super.key,
    required this.title,
    required this.buttonTitle,
    required this.onButtonPressed,
    required this.searchFieldHint,
    required this.onSearchChanged,
    required this.table,
  });

  final String title;
  final String buttonTitle;
  final void Function() onButtonPressed;
  final void Function(String query) onSearchChanged;
  final String searchFieldHint;
  final Widget table;

  @override
  Widget build(BuildContext context) {
    return ScaffoldPage(
      padding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      content: Padding(
        padding: const EdgeInsets.fromLTRB(
          12,
          WindowFrame.titleBarHeight + 8,
          12,
          14,
        ),
        child: Column(
          children: [
            Container(
              height: 92,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: AppColors.headerGradient,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withValues(alpha: 0.45)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.navy.withValues(alpha: 0.25),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                spacing: 16,
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 360,
                        height: 50,
                        child: HeaderSearchBox(
                          hint: searchFieldHint,
                          onChanged: onSearchChanged,
                        ),
                      ),
                    ),
                  ),
                  HeaderTitle(title: title),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: HeaderAddButton(
                        title: buttonTitle,
                        onPressed: onButtonPressed,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.blue.withValues(alpha: 0.14),
                      blurRadius: 18,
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
    );
  }
}
