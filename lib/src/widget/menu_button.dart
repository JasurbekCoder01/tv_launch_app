import 'package:flutter/material.dart';

class MenuButton extends StatelessWidget {
  final bool active;
  final String text;
  final bool inMenu;

  const MenuButton({
    super.key,
    required this.active,
    required this.text,
    required this.inMenu,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Colors.blueAccent : Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: inMenu && active ? Colors.white : Colors.transparent,
          width: 2,
        ),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }
}
