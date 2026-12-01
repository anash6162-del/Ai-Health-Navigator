import 'package:material_ui/material_ui.dart';

import '../screens/topic_detail_screen.dart';
import 'topic_card.dart';

class SavedTopicsSection extends StatelessWidget {
  final List<HealthTopic> topics;
  final Set<String> savedTopics;
  final Function(HealthTopic) onTopicTap;
  final Function(HealthTopic) onBookmark;

  const SavedTopicsSection({
    super.key,
    required this.topics,
    required this.savedTopics,
    required this.onTopicTap,
    required this.onBookmark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Saved Topics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D4A),
              ),
            ),
            Text(
              '${topics.length} saved',
              style: const TextStyle(
                color: Color(0xFF168B83),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (topics.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              children: [
                Icon(Icons.bookmark_border, size: 30, color: Colors.grey),
                SizedBox(height: 8),
                Text(
                  'No saved topics yet',
                  style: TextStyle(color: Colors.grey),
                ),
                SizedBox(height: 4),
                Text(
                  'Bookmark topics to find them here.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          )
        else
          ...topics.map((topic) {
            return TopicCard(
              topic: topic,
              isSaved: savedTopics.contains(topic.title),
              onTap: () => onTopicTap(topic),
              onBookmark: () => onBookmark(topic),
            );
          }),
      ],
    );
  }
}
