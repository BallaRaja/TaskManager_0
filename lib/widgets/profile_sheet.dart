import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileSheet extends StatelessWidget {
  const ProfileSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircleAvatar(radius: 40),
          const SizedBox(height: 12),
          const Text("Alex Johnson",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
          const Text("alex.johnson@example.com"),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {},
            child: const Text("Manage Account"),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: const [
                Text("AI Token Usage"),
                SizedBox(height: 6),
                LinearProgressIndicator(value: 0.72),
                SizedBox(height: 6),
                Text("720 / 1000 • Refills in 4 days"),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
          ),
          const ListTile(
            leading: Icon(Icons.help),
            title: Text("Help & feedback"),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {},
            child: const Text("Sign out"),
          ),
        ],
      ),
    );
  }
}
