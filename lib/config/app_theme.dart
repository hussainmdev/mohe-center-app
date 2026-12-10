import 'package:fluent_ui/fluent_ui.dart';

class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

abstract final class AppTheme {
  static const Color _brand = Color(0xFF6D5AEF);
  static const Color _brandSoft = Color(0xFF9E8DFF);
  static const Color _surface = Color(0xFFF6F5FF);
  static const Color _surfaceAlt = Color(0xFFF0EBFF);
  static const Color _text = Color(0xFF1F1C33);
  static const Color _muted = Color(0xFF5F5A7B);
  static const Color _border = Color(0xFFE1DCF9);

  static final FluentThemeData light = FluentThemeData(
    brightness: Brightness.light,
    accentColor: AccentColor('normal', const {
      'darkest': Color(0xFF352578),
      'darker': Color(0xFF4C3BB3),
      'dark': Color(0xFF5D4BD8),
      'normal': _brand,
      'light': Color(0xFF9A8BFF),
      'lighter': Color(0xFFB9B1FF),
      'lightest': Color(0xFFEDE9FF),
    }),
    scaffoldBackgroundColor: _surface,
    cardColor: Colors.white,
    visualDensity: VisualDensity.standard,
    typography: Typography.raw(
      display: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700, color: _text),
      titleLarge: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _text),
      title: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: _text),
      subtitle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _text),
      bodyLarge: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: _text),
      body: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: _text),
      caption: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _muted),
    ),
    navigationPaneTheme: NavigationPaneThemeData(
      backgroundColor: _brand,
      highlightColor: _brand,
      tileColor: WidgetStateProperty.resolveWith((states) {
        final isSelected = states.contains(WidgetState.selected);
        final isHovered = states.contains(WidgetState.hovered);
        if (isSelected) return Colors.white.withValues(alpha: 0.16);
        if (isHovered) return Colors.white.withValues(alpha: 0.08);
        return Colors.transparent;
      }),
      selectedTextStyle: WidgetStateProperty.resolveWith((states) {
        return const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        );
      }),
      selectedIconColor: const WidgetStatePropertyAll(Colors.white),
      unselectedIconColor: const WidgetStatePropertyAll(Color(0xFFEDE9FF)),
    ),
  );

  static final FluentThemeData dark = FluentThemeData(
    brightness: Brightness.dark,
    accentColor: AccentColor('normal', const {
      'darkest': Color(0xFF102B69),
      'darker': Color(0xFF1A47AD),
      'dark': Color(0xFF316AE8),
      'normal': _brandSoft,
      'light': Color(0xFF8BB6FF),
      'lighter': Color(0xFFB7D3FF),
      'lightest': Color(0xFFE7F0FF),
    }),
    scaffoldBackgroundColor: const Color(0xFF0F1220),
    cardColor: const Color(0xFF171A2F),
    visualDensity: VisualDensity.standard,
    micaBackgroundColor: const Color(0xFF14182C),
    navigationPaneTheme: NavigationPaneThemeData(
      backgroundColor: const Color(0xFF171A2F),
      highlightColor: _brandSoft,
      tileColor: WidgetStateProperty.resolveWith((states) {
        final isSelected = states.contains(WidgetState.selected);
        final isHovered = states.contains(WidgetState.hovered);
        if (isSelected) return _brandSoft.withValues(alpha: 0.18);
        if (isHovered) return const Color(0xFF23294A);
        return Colors.transparent;
      }),
      selectedTextStyle: WidgetStateProperty.resolveWith((states) {
        return const TextStyle(
          color: Color(0xFFF5F3FF),
          fontWeight: FontWeight.w700,
        );
      }),
      selectedIconColor: const WidgetStatePropertyAll(Color(0xFFF5F3FF)),
      unselectedIconColor: const WidgetStatePropertyAll(Color(0xFFCDC9F9)),
    ),
  );

  static const Color headerBackground = _surfaceAlt;
  static const Color panelBorder = _border;
}
