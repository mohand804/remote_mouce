import 'package:flutter/material.dart';
import 'status_indicator.dart';

class AppHeader extends StatelessWidget {
  final bool isConnected;
  final String status;
  final bool showSettings;
  final VoidCallback onSettingsTap;
  final Animation<double> pulseAnimation;

  const AppHeader({
    super.key,
    required this.isConnected,
    required this.status,
    required this.showSettings,
    required this.onSettingsTap,
    required this.pulseAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: const Icon(Icons.mouse, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Remote Mouse',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    StatusIndicator(
                      isConnected: isConnected,
                      pulseAnimation: pulseAnimation,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      status,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              showSettings ? Icons.close : Icons.settings,
              color: Colors.white,
            ),
            onPressed: onSettingsTap,
          ),
        ],
      ),
    );
  }
}
