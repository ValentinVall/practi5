import 'package:flutter/material.dart';

enum AppButtonType { online, filled, defaultType }

class AppButton extends StatelessWidget {
  final Color backgroundColor;
  final String label;
  final Color labelColor;
  final VoidCallback onPressed;
  final AppButtonType type;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor = Colors.blue,
    this.labelColor = Colors.white,
    this.type = AppButtonType.defaultType,
  });

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case AppButtonType.online:
        return OutlinedButton(
          onPressed: onPressed,
          child: Text(label, style: TextStyle(color: backgroundColor)),
        );

      case AppButtonType.filled:
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
          ),
          onPressed: onPressed,
          child: Text(label, style: TextStyle(color: labelColor)),
        );

      default:
        return TextButton(
          onPressed: onPressed,
          child: Text(label),
        );
    }
  }
}
