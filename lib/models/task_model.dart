class Task {
  final String title;
  final String subtitle;
  final bool isStarred;
  final bool isUrgent;
  final bool isAI;

  Task({
    required this.title,
    required this.subtitle,
    this.isStarred = false,
    this.isUrgent = false,
    this.isAI = false,
  });
}
