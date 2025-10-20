import 'package:flutter/material.dart';
import 'package:remote_mouce/screens/home/widgets/buttons/action_button.dart';
import 'package:remote_mouce/screens/home/widgets/cards/glass_card.dart';

class ConnectionSettingsCard extends StatelessWidget {
  final TextEditingController uriController;
  final bool isConnected;
  final VoidCallback onConnect;
  final VoidCallback onDisconnect;

  const ConnectionSettingsCard({
    super.key,
    required this.uriController,
    required this.isConnected,
    required this.onConnect,
    required this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Connection Settings',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: uriController,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: 'WebSocket Server URI',
              labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
              hintText: 'ws://192.168.1.15:8765',
              hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.4)),
              prefixIcon: const Icon(Icons.link, color: Colors.white70),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: Colors.white.withValues(alpha: 0.3),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.white, width: 2),
              ),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ActionButton(
                  onPressed: isConnected ? null : onConnect,
                  icon: Icons.power,
                  label: 'Connect',
                  color: Colors.greenAccent,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ActionButton(
                  onPressed: isConnected ? onDisconnect : null,
                  icon: Icons.power_off,
                  label: 'Disconnect',
                  color: Colors.redAccent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
