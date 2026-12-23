import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class DottedPageBackground extends StatelessWidget {
  const DottedPageBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ColoredBox(
      color: colors.background,
      child: CustomPaint(
        painter: _DotPainter(
          color: colors.pRIMARY_brandClr.withValues(alpha: 0.08),
        ),
        child: child,
      ),
    );
  }
}

class _DotPainter extends CustomPainter {
  const _DotPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const gap = 18.0;
    for (double y = 8; y < size.height; y += gap) {
      for (double x = 8; x < size.width; x += gap) {
        canvas.drawCircle(Offset(x, y), 1.1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotPainter oldDelegate) => oldDelegate.color != color;
}
