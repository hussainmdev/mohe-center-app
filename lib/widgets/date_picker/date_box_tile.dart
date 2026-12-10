import 'package:fluent_ui/fluent_ui.dart';

class DateBoxTile extends StatelessWidget {
  const DateBoxTile({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    return HoverButton(
      onPressed: onTap,
      builder: (context, states) {
        final isHovered = states.isHovered;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          width: 100,
          decoration: BoxDecoration(
            color: isHovered
                ? theme.resources.subtleFillColorSecondary
                : theme.resources.controlFillColorDefault,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: theme.resources.controlStrokeColorDefault,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: theme.typography.caption?.copyWith(
                  color: theme.resources.textFillColorSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(value, style: theme.typography.bodyStrong),
            ],
          ),
        );
      },
    );
  }
}

