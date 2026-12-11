import 'package:fluent_ui/fluent_ui.dart';
import 'package:mohe_center/config/app_theme.dart';

class WindowButton extends StatelessWidget {
  const WindowButton({super.key, required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return HoverButton(
      onPressed: onPressed,
      builder: (context, states) => Container(
        width: 34,
        height: 30,
        decoration: BoxDecoration(
          color: states.isHovered
              ? AppColors.blue
              : Colors.white.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 12,
          color: states.isHovered ? Colors.white : AppColors.navy,
        ),
      ),
    );
  }
}
