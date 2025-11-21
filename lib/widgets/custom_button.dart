import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool filled;
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.filled = true,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = const LinearGradient(
      colors: [Color(0xFF0052D4), Color(0xFF4364F7), Color(0xFF6FB1FC)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        backgroundColor: filled ? null : Colors.transparent,
        elevation: filled ? 6 : 0,
      ).copyWith(
        backgroundColor: filled
            ? MaterialStateProperty.resolveWith((states) => null)
            : MaterialStateProperty.all(Colors.transparent),
      ),
      onPressed: onPressed,
      child: Ink(
        decoration: filled
            ? BoxDecoration(gradient: gradient, borderRadius: BorderRadius.circular(14))
            : null,
        child: Container(
          alignment: Alignment.center,
          constraints: const BoxConstraints(minHeight: 44),
          child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }
}
