import 'package:fluent_ui/fluent_ui.dart';

class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

abstract final class AppColors {
  static const Color navy = Color(0xFF0A1B5C);
  static const Color blue = Color(0xFF1D5BE0);
  static const Color panel = Color(0xFFF1F5FF);
  static const Color tableHeader = Color(0xFFBCCFFF);
  static const Color tableDivider = Color(0xFFA9BDEB);
  static const Color row = Color(0xFFF2F5FF);
  static const Color rowStriped = Color(0xFFE2EAFF);
  static const Color rowBorder = Color(0xFFD6E0FA);
  static const Color rowHover = Color(0xFFCFDCFF);

  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFF3F7BEA), Color(0xFF04247F), Color(0xFF1F55E0)],
  );
}

abstract final class AppTheme {
  static const Color _brand = Color(0xFF1D5BE0);
  static const Color _brandSoft = Color(0xFF9E8DFF);
  static const Color _surface = Color(0xFFF1F5FF);
  static const Color _surfaceAlt = Color(0xFFE2EAFF);
  static const Color _text = Color(0xFF0A1B5C);
  static const Color _muted = Color(0xFF4A5A8A);
  static const Color _border = Color(0xFFD6E0FA);

  static final FluentThemeData light = FluentThemeData(
    brightness: Brightness.light,
    accentColor: AccentColor('normal', const {
      'darkest': Color(0xFF04165A),
      'darker': Color(0xFF0A2A8C),
      'dark': Color(0xFF1443B8),
      'normal': _brand,
      'light': Color(0xFF4C86F5),
      'lighter': Color(0xFF8FB2FA),
      'lightest': Color(0xFFE2EAFF),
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
      unselectedIconColor: const WidgetStatePropertyAll(Color(0xFFE2EAFF)),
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
