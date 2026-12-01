import 'package:material_ui/material_ui.dart';

// Screens
import 'topic_detail_screen.dart';

// Widgets
import '../widgets/topic_card.dart';
import '../widgets/discover_search_bar.dart';
import '../widgets/daily_health_tip.dart';
import '../widgets/saved_topics_section.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  // ==========================================
  // STATE VARIABLES
  // ==========================================

  String searchQuery = '';
  String selectedCategory = 'All';

  final Set<String> savedTopics = {};

  // ==========================================
  // CATEGORIES
  // ==========================================

  final List<String> categories = [
    'All',
    'Health',
    'Wellness',
    'Lifestyle',
    'Emergency',
  ];

  // ==========================================
  // HEALTH TOPICS
  // ==========================================

  final List<HealthTopic> topics = const [
    HealthTopic(
      title: 'Heart Health',
      category: 'Health',
      icon: Icons.favorite,
      color: Colors.red,
      description:
          'Heart health focuses on keeping your cardiovascular '
          'system healthy through informed lifestyle choices, '
          'regular checkups and awareness of heart-related conditions.',
      importance:
          'A healthy heart supports blood circulation and helps '
          'deliver oxygen throughout your body.',
      tips: [
        'Include a variety of fruits and vegetables in your meals.',
        'Enjoy regular, age-appropriate physical activity.',
        'Avoid smoking and exposure to tobacco.',
        'Attend recommended health checkups.',
      ],
    ),

    HealthTopic(
      title: 'Mental Wellness',
      category: 'Wellness',
      icon: Icons.psychology,
      color: Colors.purple,
      description:
          'Mental wellness is about emotional, psychological '
          'and social wellbeing. It influences how we think, '
          'feel and handle everyday situations.',
      importance:
          'Taking care of mental wellbeing supports learning, '
          'relationships, confidence and everyday life.',
      tips: [
        'Make time for activities you enjoy.',
        'Talk with someone you trust when you feel overwhelmed.',
        'Maintain a healthy balance between study and rest.',
        'Practice relaxation and mindfulness activities.',
      ],
    ),

    HealthTopic(
      title: 'Nutrition',
      category: 'Lifestyle',
      icon: Icons.restaurant,
      color: Colors.orange,
      description:
          'Nutrition is the process of getting the nutrients '
          'your body needs from food. A varied and balanced '
          'diet supports growth, energy and overall wellbeing.',
      importance:
          'Good nutrition provides energy and nutrients that '
          'support normal body functions and development.',
      tips: [
        'Include different fruits and vegetables in your meals.',
        'Choose a variety of food groups.',
        'Drink water regularly throughout the day.',
        'Enjoy regular meals and avoid skipping meals.',
      ],
    ),

    HealthTopic(
      title: 'First Aid',
      category: 'Emergency',
      icon: Icons.medical_services,
      color: Colors.blue,
      description:
          'First aid is the immediate assistance given to someone '
          'who is injured or suddenly becomes unwell before '
          'professional medical help arrives.',
      importance:
          'Knowing basic first-aid principles helps people '
          'recognize emergencies and seek appropriate help.',
      tips: [
        'Check that the surroundings are safe before helping.',
        'Contact emergency services when someone needs urgent help.',
        'Follow instructions from trained emergency responders.',
        'Learn first aid through a recognized training course.',
      ],
    ),

    HealthTopic(
      title: 'Fitness',
      category: 'Lifestyle',
      icon: Icons.fitness_center,
      color: Colors.green,
      description:
          'Fitness includes physical activities that support '
          'strength, movement, endurance and general wellbeing.',
      importance:
          'Regular enjoyable movement can support physical health, '
          'mood, sleep and everyday activities.',
      tips: [
        'Choose activities you enjoy, such as walking or cycling.',
        'Take breaks from sitting for long periods.',
        'Stay hydrated during physical activities.',
        'Allow time for rest and recovery.',
      ],
    ),

    HealthTopic(
      title: 'Sleep Health',
      category: 'Wellness',
      icon: Icons.bedtime,
      color: Colors.indigo,
      description:
          'Sleep health involves getting sufficient, consistent '
          'and restful sleep to support physical and mental wellbeing.',
      importance:
          'Good sleep supports memory, learning, mood, growth '
          'and everyday concentration.',
      tips: [
        'Try to maintain a consistent bedtime and wake-up time.',
        'Create a quiet and comfortable sleeping environment.',
        'Reduce screen use before bedtime.',
        'Build a relaxing bedtime routine.',
      ],
    ),
  ];

  // ==========================================
  // DAILY HEALTH TIPS
  // ==========================================

  final List<Map<String, String>> dailyTips = const [
    {
      'title': 'Stay Hydrated',
      'description':
          'Drink water regularly throughout the day to support '
          'normal body functions.',
    },
    {
      'title': 'Take Movement Breaks',
      'description':
          'Take comfortable movement breaks between long '
          'periods of sitting.',
    },
    {
      'title': 'Build a Sleep Routine',
      'description':
          'A consistent bedtime routine can support better '
          'sleep habits.',
    },
    {
      'title': 'Talk About Your Feelings',
      'description':
          'Sharing your feelings with someone you trust can '
          'support emotional wellbeing.',
    },
  ];

  // ==========================================
  // FILTERED TOPICS
  // ==========================================

  List<HealthTopic> get filteredTopics {
    return topics.where((topic) {
      final matchesSearch =
          topic.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          topic.category.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesCategory =
          selectedCategory == 'All' || topic.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  // ==========================================
  // BOOKMARKED TOPICS
  // ==========================================

  List<HealthTopic> get bookmarkedTopics {
    return topics.where((topic) => savedTopics.contains(topic.title)).toList();
  }

  // ==========================================
  // OPEN TOPIC DETAILS
  // ==========================================

  void openTopic(HealthTopic topic) {
    bool isSaved = savedTopics.contains(topic.title);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (detailContext) {
          return StatefulBuilder(
            builder: (context, updateDetail) {
              return TopicDetailScreen(
                topic: topic,
                isSaved: isSaved,

                onSaveToggle: () {
                  updateDetail(() {
                    isSaved = !isSaved;
                  });

                  setState(() {
                    if (isSaved) {
                      savedTopics.add(topic.title);
                    } else {
                      savedTopics.remove(topic.title);
                    }
                  });
                },
              );
            },
          );
        },
      ),
    );
  }

  // ==========================================
  // TOGGLE BOOKMARK
  // ==========================================

  void toggleBookmark(HealthTopic topic) {
    setState(() {
      if (savedTopics.contains(topic.title)) {
        savedTopics.remove(topic.title);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${topic.title} removed from saved topics')),
        );
      } else {
        savedTopics.add(topic.title);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${topic.title} saved successfully')),
        );
      }
    });
  }

  // ==========================================
  // SECTION TITLE
  // ==========================================

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF173D4A),
      ),
    );
  }

  // ==========================================
  // BUILD METHOD
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final dailyTipIndex = DateTime.now().day % dailyTips.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      // ======================================
      // APP BAR
      // ======================================
      appBar: AppBar(
        title: const Text(
          'Discover',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF173D4A),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      // ======================================
      // BODY
      // ======================================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // 1. INTRODUCTION

            const Text(
              'Explore Healthcare',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D4A),
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Discover health topics and useful information.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),

            const SizedBox(height: 22),

            // 2. SEARCH BAR
            DiscoverSearchBar(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),

            const SizedBox(height: 25),

            // 3. EXPLORE CATEGORIES
            sectionTitle('Explore Categories'),

            const SizedBox(height: 14),

            Wrap(
              spacing: 9,
              runSpacing: 10,

              children: categories.map((category) {
                final selected = selectedCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: selected,

                  selectedColor: const Color(0xFFDDF2EF),

                  backgroundColor: Colors.white,

                  onSelected: (_) {
                    setState(() {
                      selectedCategory = category;
                    });
                  },

                  labelStyle: TextStyle(
                    color: selected ? const Color(0xFF168B83) : Colors.black87,

                    fontWeight: FontWeight.w600,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            // 4. DAILY HEALTH TIP
            sectionTitle('Daily Health Tip'),

            const SizedBox(height: 12),

            DailyHealthTip(
              title: dailyTips[dailyTipIndex]['title']!,
              description: dailyTips[dailyTipIndex]['description']!,
            ),

            const SizedBox(height: 25),

            // 5. SAVED TOPICS
            SavedTopicsSection(
              topics: bookmarkedTopics,
              savedTopics: savedTopics,
              onTopicTap: openTopic,
              onBookmark: toggleBookmark,
            ),

            const SizedBox(height: 25),

            // 6. POPULAR TOPICS
            sectionTitle(
              searchQuery.isEmpty && selectedCategory == 'All'
                  ? 'Popular Topics'
                  : 'Search Results',
            ),

            const SizedBox(height: 12),

            if (filteredTopics.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),

                child: const Column(
                  children: [
                    Icon(Icons.search_off, size: 40, color: Colors.grey),

                    SizedBox(height: 10),

                    Text(
                      'No matching topics found',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              )
            else
              ...filteredTopics.map((topic) {
                return TopicCard(
                  topic: topic,

                  isSaved: savedTopics.contains(topic.title),

                  onTap: () => openTopic(topic),

                  onBookmark: () => toggleBookmark(topic),
                );
              }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
