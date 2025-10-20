import 'package:flutter/material.dart';
import 'package:remote_mouce/screens/home/widgets/cards/connection_settings_card.dart';
import 'package:remote_mouce/screens/home/widgets/cards/sensitivity_settings_card.dart';
import 'package:remote_mouce/screens/home/widgets/cards/server_response_card.dart';

class SettingsView extends StatelessWidget {
  final TextEditingController uriController;
  final bool isConnected;
  final VoidCallback onConnect;
  final VoidCallback onDisconnect;
  final int sensitivity;
  final ValueChanged<int> onSensitivityChanged;
  final String serverMessage;

  const SettingsView({
    super.key,
    required this.uriController,
    required this.isConnected,
    required this.onConnect,
    required this.onDisconnect,
    required this.sensitivity,
    required this.onSensitivityChanged,
    required this.serverMessage,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConnectionSettingsCard(
            uriController: uriController,
            isConnected: isConnected,
            onConnect: onConnect,
            onDisconnect: onDisconnect,
          ),
          const SizedBox(height: 20),
          SensitivitySettingsCard(
            sensitivity: sensitivity,
            onSensitivityChanged: onSensitivityChanged,
          ),
          if (serverMessage.isNotEmpty) ...[
            const SizedBox(height: 20),
            ServerResponseCard(message: serverMessage),
          ],
        ],
      ),
    );
  }
}
