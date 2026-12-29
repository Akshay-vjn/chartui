import 'package:flutter/material.dart';

class PurchaseChartCard extends StatelessWidget {
  const PurchaseChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 960,
      height: 900,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(110),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFFD2D2D2),
            offset: Offset(-12, -12),
            blurRadius: 20,
          ),
          BoxShadow(
            color: Color(0xFFFFFFFF),
            offset: Offset(14, 14),
            blurRadius: 22,
            spreadRadius: 5,
          ),
          BoxShadow(
            color: Color(0x0A000000),
            offset: Offset(3, 4),
            blurRadius: 5,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 60,
            right: 60,
            top: 62,
            child: Semantics(
              header: true,
              child: const FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  'Purchase breakup by year',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                    letterSpacing: -0.8,
                    color: Color(0xFF232323),
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            left: 50,
            top: 180,
            width: 860,
            height: 650,
            child: _PurchaseChart(),
          ),
        ],
      ),
    );
  }
}

class _PurchaseChart extends StatelessWidget {
  const _PurchaseChart();

  static const _axisLabels = ['50M', '10M', '5M', '1M', '1L'];
  static const _years = ['2018', '2019', '2020'];
  static const _labelStyle = TextStyle(
    color: Color(0xFF232323),
    fontSize: 36,
    fontWeight: FontWeight.w600,
    height: 1,
    letterSpacing: -0.8,
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          'Illustrative purchase chart for 2018, 2019, and 2020. '
          'Three stacked segments in indigo, purple, and light blue. '
          'Column heights increase each year.',
      child: Stack(
        children: [
          const Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(painter: _PurchaseChartPainter()),
            ),
          ),
          for (var i = 0; i < _axisLabels.length; i++)
            Positioned(
              left: 10,
              top: 17 + i * 120,
              width: 84,
              height: 42,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(_axisLabels[i], style: _labelStyle),
              ),
            ),
          for (var i = 0; i < _years.length; i++)
            Positioned(
              left: 175 + i * 255,
              top: 600,
              width: 120,
              height: 44,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(_years[i], style: _labelStyle),
              ),
            ),
        ],
      ),
    );
  }
}

class _PrismColors {
  const _PrismColors(this.top, this.left, this.right);

  final Color top;
  final Color left;
  final Color right;
}

class _PurchaseChartPainter extends CustomPainter {
  const _PurchaseChartPainter();

  static const _indigo = _PrismColors(
    Color(0xFFA1A5F3),
    Color(0xFF5E60A2),
    Color(0xFF7D7FC2),
  );
  static const _purple = _PrismColors(
    Color(0xFFB579D5),
    Color(0xFF753B9E),
    Color(0xFF9452BE),
  );
  static const _cyan = _PrismColors(
    Color(0xFFD0F2FC),
    Color(0xFFA3CEDC),
    Color(0xFFBCE5F1),
  );

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 860, size.height / 650);

    canvas.drawOval(
      const Rect.fromLTWH(70, 470, 780, 115),
      Paint()..color = const Color(0xFFE0E0E0),
    );

    final gridPaint = Paint()
      ..color = const Color(0xFFE9E9E9)
      ..strokeWidth = 2;
    for (var row = 0; row < 5; row++) {
      final y = 35.0 + row * 120;
      for (var x = 100.0; x < 835; x += 18) {
        canvas.drawLine(Offset(x, y), Offset(x + 9, y), gridPaint);
      }
    }

    for (var i = 0; i < 3; i++) {
      final x = 235.0 + i * 255;
      final baseTop = _drawPrism(
        canvas,
        centerX: x,
        bottom: 540,
        height: 115.0 + i * 25,
        colors: _indigo,
      );
      final middleTop = _drawPrism(
        canvas,
        centerX: x,
        bottom: baseTop - 6,
        height: 95,
        colors: _purple,
      );
      _drawPrism(
        canvas,
        centerX: x,
        bottom: middleTop - 6,
        height: 105.0 + i * 30,
        colors: _cyan,
      );
    }
    canvas.restore();
  }

  double _drawPrism(
    Canvas canvas, {
    required double centerX,
    required double bottom,
    required double height,
    required _PrismColors colors,
  }) {
    const halfWidth = 49.0;
    const depth = 22.0;
    final top = bottom - height - depth;
    final left = centerX - halfWidth;
    final right = centerX + halfWidth;

    void face(List<Offset> points, Color color) {
      final path = Path()..addPolygon(points, true);
      canvas.drawPath(path, Paint()..color = color);
    }

    face([
      Offset(left, top),
      Offset(centerX, top + depth),
      Offset(centerX, bottom),
      Offset(left, bottom - depth),
    ], colors.left);
    face([
      Offset(centerX, top + depth),
      Offset(right, top),
      Offset(right, bottom - depth),
      Offset(centerX, bottom),
    ], colors.right);
    face([
      Offset(left, top),
      Offset(centerX, top - depth),
      Offset(right, top),
      Offset(centerX, top + depth),
    ], colors.top);

    return top;
  }

  @override
  bool shouldRepaint(covariant _PurchaseChartPainter oldDelegate) => false;
}
