import 'package:fluent_ui/fluent_ui.dart';
import 'package:mohe_center/config/app_theme.dart';

/// A [ContentDialog] with the blue header bar used across the app.
class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    this.icon,
    required this.title,
    required this.content,
    required this.actions,
    this.leading,
    this.constraints = const BoxConstraints(maxWidth: 760),
  });

  final IconData? icon;
  final String title;
  final Widget content;
  final List<Widget> actions;
  final Widget? leading;
  final BoxConstraints constraints;

  @override
  Widget build(BuildContext context) {
    return ContentDialog(
      constraints: constraints,
      style: ContentDialogThemeData(
        padding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        bodyPadding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.panel,
          borderRadius: BorderRadius.circular(18),
          boxShadow: kElevationToShadow[8],
        ),
        actionsDecoration: const BoxDecoration(
          color: AppColors.rowStriped,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
        ),
        actionsPadding: const EdgeInsets.all(16),
        actionThemeData: ButtonThemeData.all(
          ButtonStyle(
            padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(vertical: 10),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ),
      ),
      title: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: AppColors.headerGradient,
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        ),
        child: IconTheme.merge(
          data: const IconThemeData(color: Colors.white),
          child: Row(
            children: [
              Expanded(child: leading ?? const SizedBox.shrink()),
              Expanded(
                flex: 4,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    if (icon != null) Icon(icon, size: 20),
                    Flexible(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
      content: content,
      actions: actions,
    );
  }
}
