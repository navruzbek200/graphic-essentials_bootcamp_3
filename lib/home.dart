import 'dart:math' as math;
import 'package:flutter/material.dart';

class ShapesHome extends StatelessWidget {
  const ShapesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            children: [
              ShapeCanvas(painter: DiamondPainter()),
              SizedBox(width: 120),
              ShapeCanvas(painter: HexagonPainter()),
              SizedBox(width: 120),
              ShapeCanvas(painter: Block3DPainter()),
            ],
          ),
        ),
      ),
    );
  }
}

class ShapeCanvas extends StatelessWidget {
  final CustomPainter painter;
  const ShapeCanvas({super.key, required this.painter});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(180, 180),
      painter: painter,
    );
  }
}

Paint _stroke() => Paint()
  ..style = PaintingStyle.stroke
  ..strokeWidth = 3
  ..color = Colors.black
  ..strokeJoin = StrokeJoin.round
  ..strokeCap = StrokeCap.round;

/// ◇ Diamond (rotated square)
class DiamondPainter extends CustomPainter {
  const DiamondPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = _stroke();
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide * 0.35;

    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..lineTo(c.dx + r, c.dy)
      ..lineTo(c.dx, c.dy + r)
      ..lineTo(c.dx - r, c.dy)
      ..close();

    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// ⬡ Regular hexagon
class HexagonPainter extends CustomPainter {
  const HexagonPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = _stroke();
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide * 0.38;

    final path = Path();
    for (int i = 0; i < 6; i++) {
      final angle = (-math.pi / 6) + (i * math.pi / 3); // -30° + 60°*i
      final x = c.dx + r * math.cos(angle);
      final y = c.dy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 🧊 Simple 3D block (front + top + side)
class Block3DPainter extends CustomPainter {
  const Block3DPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final fillFront = Paint()..color = const Color(0xFF008B8B);
    final fillTop = Paint()..color = const Color(0xFF18AFAF);
    final fillSide = Paint()..color = const Color(0xFF007B7B);

    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = Colors.white;

    final w = size.width * 0.60;
    final h = size.height * 0.42;

    // depth (3D offset)
    final dx = size.width * 0.12;
    final dy = size.height * 0.10;

    final front = Rect.fromLTWH(
      (size.width - w) / 2,
      (size.height - h) / 2,
      w,
      h,
    );

    final top = Path()
      ..moveTo(front.left, front.top)
      ..lineTo(front.left + dx, front.top - dy)
      ..lineTo(front.right + dx, front.top - dy)
      ..lineTo(front.right, front.top)
      ..close();

    final side = Path()
      ..moveTo(front.right, front.top)
      ..lineTo(front.right + dx, front.top - dy)
      ..lineTo(front.right + dx, front.bottom - dy)
      ..lineTo(front.right, front.bottom)
      ..close();

    // draw
    canvas.drawRect(front, fillFront);
    canvas.drawPath(top, fillTop);
    canvas.drawPath(side, fillSide);

    // edges like screenshot (white thin edges)
    canvas.drawRect(front, edge);
    canvas.drawPath(top, edge);
    canvas.drawPath(side, edge);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
