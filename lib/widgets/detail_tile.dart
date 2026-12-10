import 'package:fluent_ui/fluent_ui.dart';

class DetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool highlight;
  final bool isMonospace;

  const DetailTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.highlight = false,
    this.isMonospace = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);

    final valueStyle =
        (highlight
                ? theme.typography.bodyLarge?.copyWith(
                    color: theme.accentColor,
                    fontWeight: FontWeight.bold,
                  )
                : theme.typography.body)
            ?.copyWith(
              fontFamily: isMonospace ? 'Consolas' : null,
              height: 1.45,
            );

    return Container(
      width: .infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: theme.resources.dividerStrokeColorDefault,
          width: 0.8,
        ),
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: theme.accentColor),
              const SizedBox(width: 8),
              Text(
                label,
                style: theme.typography.caption?.copyWith(
                  color: theme.resources.textFillColorSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SelectableText(
            value.trim().isEmpty ? '—' : value,
            style: valueStyle,
            textAlign: TextAlign.start,
          ),
        ],
      ),
    );
  }
}
