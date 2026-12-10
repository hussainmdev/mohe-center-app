import 'package:fluent_ui/fluent_ui.dart';

class CustomTableRow extends StatelessWidget {
  const CustomTableRow({
    super.key,
    required this.cells,
    required this.flexes,
    this.isHovered = false,
  });

  final List<int> flexes;
  final List<Widget> cells;
  final bool isHovered;

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final borderSide = BorderSide(
      color: isDark ? Colors.grey[60] : Colors.black,
      width: 1,
    );
    final dividerColor = borderSide.color;
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);
    final textDirection = Directionality.of(context);
    return CustomPaint(
      foregroundPainter: _DividerPainter(
        flexes: flexes,
        color: dividerColor,
        pixelRatio: pixelRatio,
        textDirection: textDirection,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isHovered
              ? isDark
                    ? Colors.grey[30]
                    : Colors.grey[10]
              : null,
        ),

        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: .stretch,
            children: List.generate(
              cells.length,
              (index) => Expanded(
                flex: flexes[index],
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    border: BorderDirectional(bottom: borderSide),
                  ),
                  child: Column(
                    mainAxisAlignment: .center,
                    crossAxisAlignment: .stretch,
                    children: [cells[index]],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Paints the vertical column dividers snapped to whole device pixels so they
/// all render with the same crisp thickness, regardless of fractional cell
/// widths produced by flex layout.
class _DividerPainter extends CustomPainter {
  _DividerPainter({
    required this.flexes,
    required this.color,
    required this.pixelRatio,
    required this.textDirection,
  });

  final List<int> flexes;
  final Color color;
  final double pixelRatio;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    final totalFlex = flexes.fold<int>(0, (a, b) => a + b);
    if (totalFlex == 0) return;
    final thickness = pixelRatio.round().clamp(1, 1 << 20) / pixelRatio;
    final paint = Paint()..color = color;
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
  bool shouldRepaint(_DividerPainter old) =>
      old.flexes != flexes ||
      old.color != color ||
      old.pixelRatio != pixelRatio ||
      old.textDirection != textDirection;
}
