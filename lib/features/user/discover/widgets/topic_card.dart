import 'package:material_ui/material_ui.dart';

import '../screens/topic_detail_screen.dart';

class TopicCard extends StatelessWidget {
  final HealthTopic topic;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onBookmark;

  const TopicCard({
    super.key,
    required this.topic,
    required this.isSaved,
    required this.onTap,
    required this.onBookmark,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: topic.color.withValues(alpha: 0.12),
          child: Icon(topic.icon, color: topic.color),
        ),
        title: Text(
          topic.title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(topic.category, style: const TextStyle(fontSize: 12)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: onBookmark,
              icon: Icon(
                isSaved ? Icons.bookmark : Icons.bookmark_border,
                color: const Color(0xFF168B83),
              ),
              tooltip: isSaved ? 'Unsave topic' : 'Save topic',
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
