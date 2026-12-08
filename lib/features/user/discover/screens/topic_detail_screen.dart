
import 'package:material_ui/material_ui.dart';

class TopicDetailScreen extends StatelessWidget {
  final String title;
  final String category;
  final IconData icon;
  final Color color;

  const TopicDetailScreen({
    super.key,
    required this.title,
    required this.category,
    required this.icon,
    required this.color,
  });

  static const Map<String, Map<String, dynamic>> topicContent = {
    'Heart Health': {
      'intro':
      'Learn how to keep your heart healthy and reduce the risk of heart disease.',
      'sections': [
        {
          'title': 'Maintain a Healthy Diet',
          'description':
          'Eat fruits, vegetables, whole grains and heart-healthy foods. Limit excess salt and saturated fats.',
        },
        {
          'title': 'Stay Physically Active',
          'description':
          'Regular physical activity supports heart health. Choose activities that suit your fitness level.',
        },
        {
          'title': 'Know the Warning Signs',
          'description':
          'Chest discomfort, shortness of breath and sudden unexplained weakness may require urgent medical attention.',
        },
      ],
    },
    'Mental Wellness': {
      'intro':
      'Take care of your emotional and psychological wellbeing with healthy daily habits.',
      'sections': [
        {
          'title': 'Manage Stress',
          'description':
          'Try relaxation techniques, breathing exercises and activities that help you unwind.',
        },
        {
          'title': 'Get Enough Sleep',
          'description':
          'Maintain a consistent sleep schedule and create a comfortable sleeping environment.',
        },
        {
          'title': 'Talk to Someone',
          'description':
          'Sharing your feelings with trusted people or a mental health professional can help.',
        },
      ],
    },
    'Nutrition': {
      'intro':
      'Discover how balanced nutrition supports your energy, growth and overall health.',
      'sections': [
        {
          'title': 'Eat Balanced Meals',
          'description':
          'Include vegetables, fruits, protein sources and whole grains in your meals.',
        },
        {
          'title': 'Stay Hydrated',
          'description':
          'Drink water regularly throughout the day. Your hydration needs vary with activity and climate.',
        },
        {
          'title': 'Limit Processed Foods',
          'description':
          'Try to reduce foods high in added sugar, excess salt and unhealthy fats.',
        },
      ],
    },
    'First Aid': {
      'intro':
      'Understand basic first-aid principles and how to respond safely during emergencies.',
      'sections': [
        {
          'title': 'Check the Scene',
          'description':
          'Make sure the environment is safe before approaching someone who needs help.',
        },
        {
          'title': 'Get Emergency Help',
          'description':
          'Contact local emergency services when someone has a serious injury, difficulty breathing or is unresponsive.',
        },
        {
          'title': 'Learn Basic First Aid',
          'description':
          'Consider certified first-aid and CPR training so you can respond appropriately in an emergency.',
        },
      ],
    },
    'Fitness': {
      'intro':
      'Build healthier habits through regular physical activity and appropriate exercise.',
      'sections': [
        {
          'title': 'Start Slowly',
          'description':
          'Choose manageable exercises and gradually increase intensity as your fitness improves.',
        },
        {
          'title': 'Build a Routine',
          'description':
          'Combine aerobic activity, strength exercises and flexibility training where appropriate.',
        },
        {
          'title': 'Rest and Recover',
          'description':
          'Allow your body enough time to recover and pay attention to pain or unusual symptoms.',
        },
      ],
    },
    'Sleep Health': {
      'intro':
      'Learn how good sleep habits contribute to physical health, concentration and wellbeing.',
      'sections': [
        {
          'title': 'Follow a Sleep Schedule',
          'description':
          'Try to go to bed and wake up at consistent times every day.',
        },
        {
          'title': 'Create a Comfortable Environment',
          'description':
          'Keep your bedroom quiet, dark and comfortable for sleeping.',
        },
        {
          'title': 'Build a Relaxing Routine',
          'description':
          'Reduce screen use before bedtime and develop calming habits to prepare for sleep.',
        },
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    final content = topicContent[title];

    final sections =
        content?['sections'] as List<Map<String, String>>? ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF173D4A),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Color(0xFF173D4A),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: color.withValues(alpha: 0.12),
                    child: Icon(
                      icon,
                      color: color,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF173D4A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    category,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    content?['intro'] ??
                        'Explore useful health information.',
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Learn More',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D4A),
              ),
            ),
            const SizedBox(height: 14),
            ...sections.map((section) {
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      section['title'] ?? '',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF173D4A),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      section['description'] ?? '',
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 10),
            const Text(
              'Disclaimer: This information is for educational purposes '
                  'only and does not replace professional medical advice.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
