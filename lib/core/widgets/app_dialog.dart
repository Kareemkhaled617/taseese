import 'package:flutter/material.dart';

class AppDialog extends StatelessWidget {
  final String title;
  final String message;
  final bool success;
  final VoidCallback? onOk;

  const AppDialog({
    super.key,
    required this.title,
    required this.message,
    this.success = false,
    this.onOk,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        title,
        style: TextStyle(
          color: success ? Colors.green : Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            if (onOk != null) onOk!();
          },
          child: const Text("OK"),
        ),
      ],
    );
  }
}
