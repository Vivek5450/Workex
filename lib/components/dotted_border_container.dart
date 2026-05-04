import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'dart:ui' as ui;

class DottedContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double dashWidth;
  final double dashSpace;
  final double height;

  const DottedContainer({
    super.key,
    required this.child,
    this.borderRadius = 8.0,
    this.dashWidth = 8.0,
    this.dashSpace = 4.0,
    this.height = 180,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: CustomPaint(
        painter: DottedBorderPainter(
          borderRadius: borderRadius,
          dashWidth: dashWidth,
          dashSpace: dashSpace,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class DottedBorderPainter extends CustomPainter {
  final double borderRadius;
  final double dashWidth;
  final double dashSpace;
  final double height;

  DottedBorderPainter({
    this.borderRadius = 8.0,
    this.dashWidth = 8.0,
    this.dashSpace = 4.0,
    this.height =180
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = kGreyColor3
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Create a path with rounded rectangle
    final RRect rRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final Path path = Path()..addRRect(rRect);

    // Create dashed effect
    final Path dashPath = Path();
    final double totalLength = path.computeMetrics().first.length;
    final double dashPatternLength = dashWidth + dashSpace;

    for (double distance = 0; distance < totalLength; distance += dashPatternLength) {
      final ui.PathMetric metric = path.computeMetrics().first;
      dashPath.addPath(
        metric.extractPath(distance, distance + dashWidth),
        Offset.zero,
      );
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
