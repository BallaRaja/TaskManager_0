import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AddTaskSheet extends StatelessWidget {
  const AddTaskSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("New Task",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          const TextField(
            decoration: InputDecoration(
              hintText: "Add details",
              border: InputBorder.none,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Chip(label: Text("Today")),
              SizedBox(width: 8),
              Chip(label: Text("Personal")),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.calendar_today),
              const SizedBox(width: 12),
              const Icon(Icons.repeat),
              const SizedBox(width: 12),
              const Icon(Icons.star_border),
              const SizedBox(width: 12),
              const Icon(Icons.mic),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Save"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
