import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Custom RELIFE infinity-circuit brand mark matching the white & peacock-blue
/// visual identity.
class RelifeBrandHeader extends StatelessWidget {
  const RelifeBrandHeader({
    super.key,
    this.logoSize = 28,
    this.fontSize = 20,
    this.darkBackground = false,
  });

  final double logoSize;
  final double fontSize;
  final bool darkBackground;

  @override
  Widget build(BuildContext context) {
    final fg = darkBackground ? Colors.white : AppColors.primaryDark;
    final accent = darkBackground ? const Color(0xFF7BE0EE) : AppColors.primary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          size: Size(logoSize * 1.55, logoSize),
          painter: _InfinityCircuitPainter(
            primary: accent,
            accent: darkBackground ? Colors.white : AppColors.cyanAccent,
          ),
        ),
        const SizedBox(width: 9),
        Text(
          'RELIFE',
          style: TextStyle(
            color: fg,
            fontSize: fontSize,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.9,
          ),
        ),
      ],
    );
  }
}

class _InfinityCircuitPainter extends CustomPainter {
  const _InfinityCircuitPainter({
    required this.primary,
    required this.accent,
  });

  final Color primary;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    final w = size.width;
    final stroke = Paint()
      ..color = primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * 0.115
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(w * 0.25, h * 0.22)
      ..cubicTo(w * 0.04, h * 0.22, w * 0.04, h * 0.78, w * 0.25, h * 0.78)
      ..cubicTo(w * 0.44, h * 0.78, w * 0.56, h * 0.22, w * 0.75, h * 0.22)
      ..cubicTo(w * 0.96, h * 0.22, w * 0.96, h * 0.78, w * 0.75, h * 0.78)
      ..cubicTo(w * 0.56, h * 0.78, w * 0.44, h * 0.22, w * 0.25, h * 0.22);

    canvas.drawPath(path, stroke);

    // Circuit node dots on the infinity loop
    final nodeFill = Paint()..color = accent;
    final nodeRing = Paint()
      ..color = primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * 0.08;

    final p1 = Offset(w * 0.78, h * 0.22);
    final p2 = Offset(w * 0.22, h * 0.78);
    canvas.drawCircle(p1, h * 0.11, nodeFill);
    canvas.drawCircle(p1, h * 0.11, nodeRing);
    canvas.drawCircle(p2, h * 0.09, nodeFill);
  }

  @override
  bool shouldRepaint(covariant _InfinityCircuitPainter oldDelegate) =>
      oldDelegate.primary != primary || oldDelegate.accent != accent;
}
