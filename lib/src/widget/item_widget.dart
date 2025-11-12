import 'package:flutter/material.dart';
import 'package:get_apps/models.dart';

class ItemWidget extends StatelessWidget {
  final bool isSelected;
  final AppInfo app;

  const ItemWidget({super.key, required this.isSelected, required this.app});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.blueAccent : Colors.transparent,
          width: 2,
        ),
        color: isSelected
            ? Colors.white.withOpacity(0.08)
            : Colors.white.withOpacity(0.02),
        boxShadow: [
          if (isSelected)
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.4),
              blurRadius: 15,
            ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.memory(
            app.appIcon,
            width: isSelected ? 90 : 75,
            height: isSelected ? 90 : 75,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 10),
          Text(
            app.appName,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSelected ? 16 : 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
