import 'package:flutter/material.dart';

class DottedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    const double dotSpacing = 6.0;
    const double dotWidth = 2.0;
    double startX = dotWidth / 2;

    while (startX < size.width) {
      canvas.drawCircle(Offset(startX, size.height / 2), dotWidth, paint);
      startX += dotSpacing;
    }
  }

  @override
  bool shouldRepaint(DottedBorderPainter oldDelegate) => false;
}

class TicketContainer extends StatelessWidget {
  const TicketContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 100,
      child: Material(
        child: Container(
          width: 100,
          height: 100,
          color: Colors.red,
          child: CustomPaint(
            painter: DottedBorderPainter(),
            child: const Center(
              child: Text(
                'Ticket',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
