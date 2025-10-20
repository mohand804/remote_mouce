import 'package:flutter/material.dart';
import 'package:remote_mouce/screens/home/widgets/buttons/control_button.dart';

class ControlButtonsPanel extends StatelessWidget {
  final Function(String button) onClickButton;

  const ControlButtonsPanel({super.key, required this.onClickButton});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ControlButton(
            icon: Icons.mouse,
            label: 'Left',
            onTap: () => onClickButton('left'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ControlButton(
            icon: Icons.radio_button_unchecked,
            label: 'Middle',
            onTap: () => onClickButton('middle'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ControlButton(
            icon: Icons.mouse,
            label: 'Right',
            onTap: () => onClickButton('right'),
          ),
        ),
      ],
    );
  }
}
