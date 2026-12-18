import 'package:flutter/material.dart';

class Pill extends StatelessWidget {
  const Pill({
    super.key,
    required this.title,
    required this.onPressed,
    required this.backgroundColor,
    this.isSelected = false,
  });

  final String title;
  final Color? backgroundColor;
  final VoidCallback onPressed;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: isSelected,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: isSelected ? const Color(0xFF245EEA) : Colors.white,
          foregroundColor: isSelected ? Colors.white : const Color(0xFF61718F),
          minimumSize: const Size(0, 38),
          padding: const EdgeInsets.symmetric(horizontal: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: isSelected ? const Color(0xFF245EEA) : const Color(0xFFE3EAF6)),
          ),
        ),
        child: Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.3)),
      ),
    );
  }
}
