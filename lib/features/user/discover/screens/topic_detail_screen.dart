import 'package:material_ui/material_ui.dart';

class HealthTopic {
  final String title;
  final String category;
  final IconData icon;
  final Color color;
  final String description;
  final List<String> tips;
  final String importance;

  const HealthTopic({
    required this.title,
    required this.category,
    required this.icon,
    required this.color,
    required this.description,
    required this.tips,
    required this.importance,
  });
}

class TopicDetailScreen extends StatelessWidget {
  final HealthTopic topic;
  final bool isSaved;
  final VoidCallback onSaveToggle;

  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.isSaved,
    required this.onSaveToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text(
          topic.title,
          style: const TextStyle(
            color: Color(0xFF173D4A),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: onSaveToggle,
            icon: Icon(
              isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: const Color(0xFF168B83),
            ),
            tooltip: isSaved ? 'Remove bookmark' : 'Save topic',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Topic header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: topic.color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: topic.color.withValues(alpha: 0.15),
                    child: Icon(topic.icon, color: topic.color, size: 32),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    topic.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF173D4A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    topic.category,
                    style: TextStyle(
                      color: topic.color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'About this topic',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D4A),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              topic.description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.7,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Why is it important?',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D4A),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              topic.importance,
              style: const TextStyle(
                fontSize: 14,
                height: 1.7,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Helpful tips',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D4A),
              ),
            ),

            const SizedBox(height: 12),

            ...topic.tips.map((tip) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: topic.color,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        tip,
                        style: const TextStyle(fontSize: 13, height: 1.5),
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF4F8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Color(0xFF168B83)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'This information is for general education '
                      'and does not replace professional medical '
                      'advice. Seek appropriate medical help when needed.',
                      style: TextStyle(fontSize: 12, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
