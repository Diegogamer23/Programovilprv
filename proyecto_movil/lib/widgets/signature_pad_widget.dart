import 'package:flutter/material.dart';


class SignaturePad extends StatefulWidget {
  final List<List<Map<String, dynamic>>> initialStrokes;
  final ValueChanged<List<List<Map<String, dynamic>>>> onChanged;

  const SignaturePad({
    super.key,
    required this.initialStrokes,
    required this.onChanged,
  });

  @override
  State<SignaturePad> createState() => _SignaturePadState();
}

class _SignaturePadState extends State<SignaturePad> {
  late List<List<Offset>> _strokes;

  @override
  void initState() {
    super.initState();
    _strokes = widget.initialStrokes
        .map(
          (stroke) => stroke
              .map(
                (point) => Offset(
                  (point['x'] as num?)?.toDouble() ?? 0,
                  (point['y'] as num?)?.toDouble() ?? 0,
                ),
              )
              .toList(),
        )
        .toList();
  }

  void _notify() => widget.onChanged(
    _strokes
        .map(
          (stroke) =>
              stroke.map((point) => {'x': point.dx, 'y': point.dy}).toList(),
        )
        .toList(),
  );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        height: 130,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFCDC5BF)),
          borderRadius: BorderRadius.circular(8),
          color: const Color(0xFFFCFBFA),
        ),
        child: Semantics(
          label: 'Área de firma. Dibuja con el dedo o con el mouse.',
          hint: 'Usa Limpiar firma para borrar y volver a intentarlo.',
          child: GestureDetector(
            onPanStart: (details) => setState(() {
              _strokes.add([details.localPosition]);
              _notify();
            }),
            onPanUpdate: (details) => setState(() {
              if (_strokes.isNotEmpty) _strokes.last.add(details.localPosition);
              _notify();
            }),
            child: CustomPaint(
              painter: _SignaturePainter(_strokes),
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
      Align(
        alignment: Alignment.centerRight,
        child: TextButton.icon(
          onPressed: _strokes.isEmpty
              ? null
              : () => setState(() {
                  _strokes.clear();
                  _notify();
                }),
          icon: const Icon(Icons.refresh, size: 18),
          label: const Text('Limpiar firma'),
        ),
      ),
    ],
  );
}

class _SignaturePainter extends CustomPainter {
  final List<List<Offset>> strokes;
  _SignaturePainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF292521)
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    for (final stroke in strokes) {
      if (stroke.length == 1) {
        canvas.drawCircle(stroke.first, 1.2, paint..style = PaintingStyle.fill);
      }
      if (stroke.length > 1) {
        final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
        for (final point in stroke.skip(1)) {
          path.lineTo(point.dx, point.dy);
        }
        canvas.drawPath(path, paint..style = PaintingStyle.stroke);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SignaturePainter oldDelegate) => true;
}
