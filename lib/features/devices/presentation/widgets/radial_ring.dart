import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

/// A circular progress ring: a soft track and an arc for [fraction],
/// starting at twelve o'clock and running clockwise. The arc eases to each
/// new value, so a once-a-second tick reads as continuous motion.
class RadialRing extends StatelessWidget {
  final double fraction;
  final Color color;
  final double size;
  final double stroke;
  final Widget? child;

  /// A handle at the end of the arc, for a ring the user can turn.
  final bool knob;

  /// Follow [fraction] at once (while a finger turns the ring).
  final bool instant;

  const RadialRing({
    super.key,
    required this.fraction,
    required this.color,
    this.size = 260,
    this.stroke = 18,
    this.child,
    this.knob = false,
    this.instant = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: fraction.clamp(0, 1)),
        duration: instant || MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) => CustomPaint(
          painter: _RingPainter(
            fraction: value,
            color: color,
            stroke: stroke,
            knob: knob,
          ),
          child: child,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double fraction;
  final Color color;
  final double stroke;
  final bool knob;

  const _RingPainter({
    required this.fraction,
    required this.color,
    required this.stroke,
    required this.knob,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(stroke / 2);
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = AppColors.surfaceMuted,
    );
    if (fraction <= 0) return;
    const start = -math.pi / 2;
    final sweep = math.pi * 2 * fraction;
    canvas.drawArc(
      rect,
      start,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(
          startAngle: 0,
          endAngle: math.pi * 2,
          transform: const GradientRotation(start),
          colors: [color.withValues(alpha: 0.55), color],
          stops: [0, fraction.clamp(0.01, 1)],
        ).createShader(rect),
    );
    if (!knob) return;
    final angle = start + sweep;
    final center =
        rect.center +
        Offset(math.cos(angle), math.sin(angle)) * (rect.width / 2);
    canvas.drawCircle(
      center,
      stroke * 0.75,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawCircle(center, stroke * 0.7, Paint()..color = Colors.white);
    canvas.drawCircle(center, stroke * 0.3, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction ||
      old.color != color ||
      old.stroke != stroke ||
      old.knob != knob;
}
