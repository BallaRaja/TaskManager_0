import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TopTabs extends StatelessWidget {
  const TopTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _tab("My Tasks", true),
        _tab("Custom lists", false),
        _tab("Add new list", false),
      ],
    );
  }

  Widget _tab(String text, bool active) {
    return Padding(
      padding: const EdgeInsets.only(right: 24),
      child: Column(
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              color: active ? AppTheme.primary : Colors.grey,
            ),
          ),
          if (active)
            Container(
              margin: const EdgeInsets.only(top: 6),
              height: 3,
              width: 40,
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}
