import 'package:flutter/material.dart';

class ButtonKalku extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const ButtonKalku({super.key, required this.label, required this.onTap});

  bool get _isOperator {
    return ['+', '-', '*', '/', '='].contains(label);
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: SizedBox(
          height: 60,
          child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _isOperator ? Colors.black : Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
