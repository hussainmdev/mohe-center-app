import 'dart:io';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:mohe_center/widgets/window/window_button.dart';
import 'package:window_manager/window_manager.dart';

class WindowFrame extends StatelessWidget {
  const WindowFrame({super.key, required this.child});

  static const double titleBarHeight = 64;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: CustomPaint(painter: _WallpaperPainter())),
        Positioned.fill(child: child),
        if (Platform.isWindows) ...[
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: titleBarHeight,
            child: DragToMoveArea(child: SizedBox.expand()),
          ),
          Positioned(
            top: 30,
            right: 18,
            child: Row(
              spacing: 14,
              children: [
                WindowButton(
                  icon: FluentIcons.chrome_minimize,
                  onPressed: () => windowManager.minimize(),
                ),
                WindowButton(
                  icon: FluentIcons.checkbox,
                  onPressed: () async {
                    if (await windowManager.isMaximized()) {
                      await windowManager.unmaximize();
                    } else {
                      await windowManager.maximize();
                    }
                  },
                ),
                WindowButton(
                  icon: FluentIcons.chrome_close,
                  onPressed: () => windowManager.close(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _WallpaperPainter extends CustomPainter {
  const _WallpaperPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final bounds = Offset.zero & size;

    canvas.drawRect(
      bounds,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFD6E0FF), Color(0xFFEDF2FF), Color(0xFFBFD3FF)],
        ).createShader(bounds),
    );

    // Large sweeping wave across the top.
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.06, 0)
        ..lineTo(w, 0)
        ..lineTo(w, 130)
        ..cubicTo(w * 0.7, 40, w * 0.4, 280, 0, 150)
        ..lineTo(0, 120)
        ..close(),
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF7FB2FF), Color(0xFF1E5BF0), Color(0xFF5C8BFF)],
        ).createShader(bounds),
    );

    // Soft highlights layered over the wave.
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.28, 0)
        ..cubicTo(w * 0.5, 10, w * 0.66, 30, w * 0.75, 90)
        ..cubicTo(w * 0.55, 70, w * 0.35, 90, w * 0.12, 160)
        ..close(),
      Paint()..color = Colors.white.withValues(alpha: 0.35),
    );
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.4, 0)
        ..cubicTo(w * 0.56, 0, w * 0.68, 20, w * 0.74, 80)
        ..cubicTo(w * 0.62, 40, w * 0.5, 30, w * 0.4, 0)
        ..close(),
      Paint()..color = Colors.white.withValues(alpha: 0.6),
    );

    // Bottom right accent.
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.7, h)
        ..quadraticBezierTo(w * 0.88, h - 10, w, h - 70)
        ..lineTo(w, h)
        ..close(),
      Paint()..color = const Color(0xFF4C86F5),
    );
  }

  @override
  bool shouldRepaint(_WallpaperPainter oldDelegate) => false;
}
