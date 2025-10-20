import 'package:flutter/material.dart';
import 'package:remote_mouce/screens/home/widgets/cards/glass_card.dart';

class SensitivitySettingsCard extends StatelessWidget {
  final int sensitivity;
  final ValueChanged<int> onSensitivityChanged;

  const SensitivitySettingsCard({
    super.key,
    required this.sensitivity,
    required this.onSensitivityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sensitivity',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.speed, color: Colors.white70),
              Expanded(
                child: Slider(
                  value: sensitivity.toDouble(),
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: sensitivity.toString(),
                  activeColor: Colors.white,
                  inactiveColor: Colors.white.withValues(alpha: 0.3),
                  onChanged: (value) => onSensitivityChanged(value.toInt()),
                ),
              ),
              Text(
                '$sensitivity',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
