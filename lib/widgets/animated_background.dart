import 'dart:math';
import 'package:flutter/material.dart';
import '../theme.dart';

/// Yumuşak yumuşak hareket eden gradient blob arkaplanı
class AnimatedBackground extends StatefulWidget {
  final Widget child;
  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.bg,
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _ctrl,
            builder: (_, __) {
              return CustomPaint(
                size: Size.infinite,
                painter: _BlobsPainter(_ctrl.value),
              );
            },
          ),
          // Grid overlay (hafif)
          Positioned.fill(
            child: CustomPaint(painter: _GridPainter()),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _BlobsPainter extends CustomPainter {
  final double t;
  _BlobsPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..maskFilter = const MaskFilter.blur(BlurStyle.normal, 80);

    // Cyan blob
    final cx1 = size.width * 0.2 + sin(t * 2 * pi) * 40;
    final cy1 = size.height * 0.15 + cos(t * 2 * pi) * 30;
    paint.color = AppTheme.accent.withOpacity(0.18);
    canvas.drawCircle(Offset(cx1, cy1), 140, paint);

    // Purple blob
    final cx2 = size.width * 0.85 + cos(t * 2 * pi + 1) * 50;
    final cy2 = size.height * 0.6 + sin(t * 2 * pi + 1) * 40;
    paint.color = AppTheme.accent2.withOpacity(0.15);
    canvas.drawCircle(Offset(cx2, cy2), 160, paint);

    // Bottom glow
    final cx3 = size.width * 0.5 + sin(t * 2 * pi + 2) * 60;
    final cy3 = size.height * 0.95;
    paint.color = AppTheme.accent.withOpacity(0.08);
    canvas.drawCircle(Offset(cx3, cy3), 200, paint);
  }

  @override
  bool shouldRepaint(_BlobsPainter old) => old.t != t;
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.border.withOpacity(0.12)
      ..strokeWidth = 0.5;
    const step = 40.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => false;
}
