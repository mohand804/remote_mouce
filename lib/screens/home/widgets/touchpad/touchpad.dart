import 'package:flutter/material.dart';
import 'package:remote_mouce/screens/home/widgets/cards/glass_card.dart';

class Touchpad extends StatefulWidget {
  final int sensitivity;
  final Function(int dx, int dy) onMove;

  const Touchpad({super.key, required this.sensitivity, required this.onMove});

  @override
  State<Touchpad> createState() => _TouchpadState();
}

class _TouchpadState extends State<Touchpad> {
  Offset? _lastPosition;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: GestureDetector(
        onPanStart: (details) {
          _lastPosition = details.localPosition;
        },
        onPanUpdate: (details) {
          if (_lastPosition != null) {
            final dx =
                (details.localPosition.dx - _lastPosition!.dx) *
                widget.sensitivity;
            final dy =
                (details.localPosition.dy - _lastPosition!.dy) *
                widget.sensitivity;
            widget.onMove(dx.toInt(), dy.toInt());
            _lastPosition = details.localPosition;
          }
        },
        onPanEnd: (details) {
          _lastPosition = null;
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.15),
                Colors.white.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.touch_app,
                  size: 64,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
                const SizedBox(height: 16),
                Text(
                  'Touchpad',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Drag to move cursor',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
