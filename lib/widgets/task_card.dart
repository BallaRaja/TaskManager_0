import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool starred;
  final bool urgent;
  final bool ai;

  const TaskCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.starred = false,
    this.urgent = false,
    this.ai = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Icon(Icons.radio_button_unchecked, color: Colors.grey),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ),
                      if (ai)
                        const Icon(Icons.auto_awesome,
                            size: 16, color: AppTheme.primary),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: urgent ? Colors.red : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.star,
              color: starred ? Colors.amber : Colors.grey.shade300,
            ),
          ],
        ),
      ),
    );
  }
}
