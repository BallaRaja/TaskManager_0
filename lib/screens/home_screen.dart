import 'package:flutter/material.dart';
import '../widgets/task_card.dart';
import '../widgets/ai_banner.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/profile_sheet.dart';
import '../widgets/top_tabs.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasks"),
        leading: const Icon(Icons.menu, color: Colors.black),
        actions: [
          GestureDetector(
            onTap: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              builder: (_) => const ProfileSheet(),
            ),
            child: const Padding(
              padding: EdgeInsets.only(right: 16),
              child: CircleAvatar(child: Icon(Icons.person)),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          builder: (_) => const AddTaskSheet(),
        ),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          TopTabs(),
          SizedBox(height: 16),
          AIBanner(),
          SizedBox(height: 16),
          TaskCard(
            title: "Review Q3 Marketing Plan",
            subtitle: "Today, 10:00 AM • Work",
            urgent: true,
          ),
          TaskCard(
            title: "Buy milk and coffee",
            subtitle: "AI Suggested • Groceries",
            starred: true,
            ai: true,
          ),
          TaskCard(
            title: "Email design team about assets",
            subtitle: "Tomorrow, 9:00 AM",
          ),
          TaskCard(
            title: "Prepare presentation slides",
            subtitle: "Wed, Oct 24",
          ),
        ],
      ),
    );
  }
}
