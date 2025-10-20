import 'package:flutter/material.dart';
import 'touchpad/control_buttons_panel.dart';
import 'touchpad/touchpad.dart';
import 'disconnected_view.dart';

class MainControlView extends StatelessWidget {
  final bool isConnected;
  final int sensitivity;
  final Function(int dx, int dy) onMove;
  final Function(String button) onClickButton;

  const MainControlView({
    super.key,
    required this.isConnected,
    required this.sensitivity,
    required this.onMove,
    required this.onClickButton,
  });

  @override
  Widget build(BuildContext context) {
    if (!isConnected) {
      return const DisconnectedView();
    }

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Touchpad(sensitivity: sensitivity, onMove: onMove),
          ),
          const SizedBox(height: 20),
          ControlButtonsPanel(onClickButton: onClickButton),
        ],
      ),
    );
  }
}
