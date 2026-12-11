import 'package:fluent_ui/fluent_ui.dart';

class HeaderSearchBox extends StatelessWidget {
  const HeaderSearchBox({super.key, required this.hint, required this.onChanged});

  final String hint;
  final void Function(String query) onChanged;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(26);
    return TextBox(
      placeholder: hint,
      placeholderStyle: const TextStyle(color: Color(0xFFA9BBEA), fontSize: 16),
      style: const TextStyle(color: Colors.white, fontSize: 16),
      cursorColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 13),
      prefix: const Padding(
        padding: EdgeInsets.only(left: 18, right: 6),
        child: Icon(FluentIcons.search, size: 22, color: Colors.white),
      ),
      decoration: WidgetStatePropertyAll(
        BoxDecoration(
          color: const Color(0xFF0B2260).withValues(alpha: 0.85),
          borderRadius: radius,
        ),
      ),
      foregroundDecoration: WidgetStatePropertyAll(
        BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
        ),
      ),
      onChanged: onChanged,
    );
  }
}
