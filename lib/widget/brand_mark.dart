import 'package:flutter/material.dart';
import 'package:productiv_mobile/theme/appcolors.dart';

/// The ProductivDesk mark: three stacked cards with a check and two lines.
/// Drawn from the design's 120x120 SVG, so it needs no image asset.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 56});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
        dimension: size,
        child: CustomPaint(painter: _MarkPainter()),
      );
}

class _MarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 120;
    canvas.scale(s);

    void card(double x, double y, Color c) => canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x, y, 72, 50), const Radius.circular(13)),
        Paint()..color = c);

    card(33, 26, AppColors.tealDeep);
    card(24, 35, AppColors.tealLight);
    card(15, 44, AppColors.primary);

    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(
      Path()
        ..moveTo(25, 69)
        ..lineTo(31, 75)
        ..lineTo(42.5, 63.5),
      stroke..strokeWidth = 6,
    );
    final lines = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 5.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(51, 63.5), const Offset(77, 63.5), lines);
    canvas.drawLine(const Offset(51, 75), const Offset(69, 75), lines);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
