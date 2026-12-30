import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Four-point Shopora brand sparkle rendered at any size.
class SparkleGlyph extends StatelessWidget {
  const SparkleGlyph({super.key, required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _SparkleGlyphPainter(color: color)),
    );
  }
}

/// Shopora brand mark: pine icon box with a cream four-point sparkle and wordmark.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.iconScale = 1});

  /// Scales the icon box, glyph, radius, and gap proportionally.
  final double iconScale;

  @override
  Widget build(BuildContext context) {
    final double iconBoxSize = AppSizes.brandIconBox * iconScale;
    final double glyphSize = iconBoxSize * 0.5625;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconBoxSize,
          height: iconBoxSize,
          decoration: BoxDecoration(
            color: AppColors.pineSurface,
            borderRadius: BorderRadius.circular(AppRadii.brandIcon * iconScale),
          ),
          alignment: Alignment.center,
          child: SparkleGlyph(size: glyphSize, color: AppColors.brandIconGlyph),
        ),
        SizedBox(width: AppSpacing.brandMarkGap * iconScale),
        Text('Shopora', style: AppTextStyles.brandWordmark),
      ],
    );
  }
}

class _SparkleGlyphPainter extends CustomPainter {
  const _SparkleGlyphPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cx = w / 2;
    final double cy = h / 2;

    final path = Path()
      ..moveTo(cx, 0)
      ..quadraticBezierTo(cx, cy, w, cy)
      ..quadraticBezierTo(cx, cy, cx, h)
      ..quadraticBezierTo(cx, cy, 0, cy)
      ..quadraticBezierTo(cx, cy, cx, 0)
      ..close();

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(_SparkleGlyphPainter oldDelegate) =>
      oldDelegate.color != color;
}
