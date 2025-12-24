import 'package:flutter/material.dart';
import '../widgets/task_card.dart';

class StarredScreen extends StatelessWidget {
  const StarredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Starred"),
        leading: const BackButton(),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.filter_list),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          TaskCard(
            title: "Review Q3 Marketing Report",
            subtitle: "High Priority • Due Today",
            starred: true,
            urgent: true,
          ),
          TaskCard(
            title: "Prepare presentation slides",
            subtitle: "AI Insight: Focus on visuals",
            starred: true,
            ai: true,
          ),
        ],
      ),
    );
  }
}
