import 'package:fluent_ui/fluent_ui.dart';
import 'package:mohe_center/config/app_theme.dart';

/// Paints the vertical column dividers snapped to whole device pixels so they
/// all render with the same crisp thickness, regardless of fractional cell
/// widths produced by flex layout.
class ColumnDividerPainter extends CustomPainter {
  ColumnDividerPainter({
    required this.flexes,
    required this.pixelRatio,
    required this.textDirection,
  });

  final List<int> flexes;
  final double pixelRatio;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    final totalFlex = flexes.fold<int>(0, (a, b) => a + b);
    if (totalFlex == 0) return;
    final thickness = pixelRatio.round().clamp(1, 1 << 20) / pixelRatio;
    final paint = Paint()..color = AppColors.tableDivider;
    var cumulative = 0;
    for (var i = 0; i < flexes.length - 1; i++) {
      cumulative += flexes[i];
      var x = size.width * cumulative / totalFlex;
      if (textDirection == TextDirection.rtl) x = size.width - x - thickness;
      final snapped = (x * pixelRatio).round() / pixelRatio;
      canvas.drawRect(Rect.fromLTWH(snapped, 0, thickness, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(ColumnDividerPainter old) =>
      old.flexes != flexes ||
      old.pixelRatio != pixelRatio ||
      old.textDirection != textDirection;
}
