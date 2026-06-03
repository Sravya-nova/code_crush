import 'package:flutter/material.dart';

enum ButtonType { filled, outlined, text }

/// A highly reusable Button widget that adapts to different styles.
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final bool isLoading;
  final IconData? icon;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.filled,
    this.isLoading = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final Widget label = icon != null
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 8),
              Text(text),
            ],
          )
        : Text(text);

    return switch (type) {
      ButtonType.filled => FilledButton(
          onPressed: onPressed,
          child: label,
        ),
      ButtonType.outlined => OutlinedButton(
          onPressed: onPressed,
          child: label,
        ),
      ButtonType.text => TextButton(
          onPressed: onPressed,
          child: label,
        ),
    };
  }
}
