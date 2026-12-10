import 'package:fluent_ui/fluent_ui.dart';

class ChoiceBox extends StatelessWidget {
  const ChoiceBox({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final accent = theme.accentColor.defaultBrushFor(theme.brightness);

    return HoverButton(
      onPressed: onTap,
      builder: (context, states) {
        final isHovered = states.isHovered;
        return Container(
          width: 48,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? accent
                : isHovered
                ? theme.resources.cardBackgroundFillColorSecondary
                : theme.resources.cardBackgroundFillColorDefault,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: selected ? accent : theme.resources.cardStrokeColorDefault,
            ),
          ),
          child: Text(
            text,
            style: theme.typography.body?.copyWith(
              color: selected
                  ? Colors.white
                  : theme.resources.textFillColorPrimary,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        );
      },
    );
  }
}
