import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../config/colors.dart';

class LayersBackgroundWidget extends StatelessWidget {

  final int numberOfBubbles;
  List<Color> bubbleColors = [       // Custom color list
    Colors.red.withOpacity(0.1),
    Colors.green.withOpacity(0.09),
    Colors.blue.withOpacity(0.1),
    Colors.yellow.withOpacity(0.15),
    Colors.orange.withOpacity(0.08),
    Colors.purple.withOpacity(0.05),
  ];

  LayersBackgroundWidget({
    this.numberOfBubbles = 20,

    super.key});

  
  
  @override
  Widget build(BuildContext context) {

    final Random random = Random();
    final List<_Bubble> bubbles = List.generate(
      numberOfBubbles,
          (index) => _Bubble(random: random, colors: bubbleColors),
    );

    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _BubblesPainter(bubbles: bubbles, size: MediaQuery.of(context).size),
          ),
        ),
        // Your main content
      ],
    );

  }
  

}


class _Bubble {
  final Random random;
  double x, y, size;
  Color color;

  _Bubble({required this.random, required List<Color> colors})
      : x = random.nextDouble(),
        y = random.nextDouble(),
        size = random.nextDouble() * 20 + 10,
        color = colors[random.nextInt(colors.length)]
            .withOpacity(random.nextDouble() * 0.4 + 0.2); // Random opacity
}




class _BubblesPainter extends CustomPainter {
  final List<_Bubble> bubbles;
  final Size size;

  _BubblesPainter({required this.bubbles, required this.size});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    paint.color = Colors.yellow.withOpacity(0.5);
    final offsetX = 0.95 * size.width;
    final offsetY = 0.5 * size.height;
    canvas.drawCircle(Offset(offsetX, offsetY), 70, paint);


    paint.color =  Colors.lightBlueAccent.shade100.withOpacity(0.2);
    final offsetX1 = 0.17 * size.width;
    final offsetY1 = 0.37 * size.height;
    canvas.drawCircle(Offset(offsetX1, offsetY1), 90, paint);


    paint.color =  Colors.lightBlueAccent.shade100.withOpacity(0.2);
    final offsetX2 = 0.65 * size.width;
    final offsetY2 = 0.7 * size.height;
    canvas.drawCircle(Offset(offsetX2, offsetY2), 70, paint);



    // top half
    paint.color =  colorPrimary1.withOpacity(0.95);
    final offsetX3 = 0.91 * size.width;
    final offsetY3 = 0.01 * size.height;
    canvas.drawCircle(Offset(offsetX3, offsetY3), 175, paint);


    // bottom half
    paint.color =  colorOrangeLight.withOpacity(0.5);
    final offsetX4 = 0.25 * size.width;
    final offsetY4 = 0.99 * size.height;
    canvas.drawCircle(Offset(offsetX4, offsetY4), 190, paint);


    paint.color = Colors.deepPurple.withOpacity(0.95);
    final offsetX5 = 0.82 * size.width;
    final offsetY5 = 0.95 * size.height;
    canvas.drawCircle(Offset(offsetX5, offsetY5), 100, paint);


    paint.color = Colors.redAccent.withOpacity(0.3);
    final offsetX6 = 0.37 * size.width;
    final offsetY6 = 0.17 * size.height;
    canvas.drawCircle(Offset(offsetX6, offsetY6), 50, paint);



    paint.color =  Colors.green.withOpacity(0.3);
    final offsetX7 = 0.65 * size.width;
    final offsetY7 = 0.35 * size.height;
    canvas.drawCircle(Offset(offsetX7, offsetY7), 60, paint);
    //
    //
    paint.color =  Colors.redAccent.shade100.withOpacity(0.1);
    final offsetX8 = 0.25 * size.width;
    final offsetY8 = 0.6 * size.height;
    canvas.drawCircle(Offset(offsetX8, offsetY8), 55, paint);

    for (var bubble in bubbles) {
      paint.color = bubble.color;
      final offsetX = bubble.x * size.width;
      final offsetY = bubble.y * size.height;
      canvas.drawCircle(Offset(offsetX, offsetY), bubble.size, paint);
    }

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    if (oldDelegate is _BubblesPainter) {
      return oldDelegate.size != size;
    }
    return true;
  }
}
