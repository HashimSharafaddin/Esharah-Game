import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../config/colors.dart';

class BottomHalfCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = colorOrangeLight.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height * 2);
    final startAngle = -3.14;
    final sweepAngle = 3.14;

    canvas.drawArc(rect, startAngle, sweepAngle, true, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


class TopHalfCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = colorPrimary1
      // ..color = Colors.lightBlueAccent.shade100
      ..style = PaintingStyle.fill;

    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height * 2);
    final startAngle = 3.14;
    final sweepAngle = -3.14;

    canvas.drawArc(rect, startAngle, sweepAngle, true, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}



class BorderedCirclePainter extends CustomPainter {
   Color circleColor;
   double circleSize;


   BorderedCirclePainter({required this.circleColor, this.circleSize = 100});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.lightBlueAccent.shade100
      ..style = PaintingStyle.fill;



    Paint outerCirclePaint = Paint()..color = circleColor
      ..style = PaintingStyle.stroke
      ..strokeWidth= circleSize / 5;
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), circleSize, outerCirclePaint); // the outer circle

    // Paint innerCirclePaint = Paint()..color = Colors.white;
    // canvas.drawCircle(Offset(size.width / 2, size.height / 2), 90, innerCirclePaint);  // the inner circle
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


class ColoredCirclePainter extends CustomPainter {
   Color circleColor;
   double circleSize;


   ColoredCirclePainter({required this.circleColor, this.circleSize = 100});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.lightBlueAccent.shade100
      ..style = PaintingStyle.fill;

    Paint outerCirclePaint = Paint()..color = circleColor ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), circleSize, outerCirclePaint); // the outer circle

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}