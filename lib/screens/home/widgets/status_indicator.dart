import 'package:flutter/material.dart';

class StatusIndicator extends StatelessWidget {
  final bool isConnected;
  final Animation<double> pulseAnimation;

  const StatusIndicator({
    super.key,
    required this.isConnected,
    required this.pulseAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseAnimation,
      builder: (context, child) {
        return Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isConnected ? Colors.greenAccent : Colors.red.shade300,
            boxShadow: isConnected
                ? [
                    BoxShadow(
                      color: Colors.greenAccent.withValues(
                        alpha: 0.6 * pulseAnimation.value,
                      ),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
        );
      },
    );
  }
}
