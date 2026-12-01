import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

// Existing screens
import '../../ai_coordinator/screens/ai_coordinator_screen.dart';
import '../../discover/screens/discover_screen.dart';
import '../../notifications/screens/notification_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../hospitals/screens/hospital_screen.dart';
import '../../doctors/screens/doctor_screen.dart';
import '../../lab_tests/screens/lab_test_screen.dart';
import '../../pharmacy/screens/pharmacy_screen.dart';
import '../../appointments/screens/appointment_screen.dart';
import '../../care_journey/screens/care_journey_screen.dart';

// Home widgets
import '../widgets/home_header.dart';
import '../widgets/ai_coordinator_card.dart';
import '../widgets/healthcare_services.dart';
import '../widgets/upcoming_appointment_card.dart';
import '../widgets/care_journey_card.dart';

// ==========================================
// HOME SCREEN
// ==========================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final PageController controller = PageController();

  void jumpToPage(int index) {
    setState(() {
      selectedIndex = index;
    });

    controller.jumpToPage(index);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        children: [
          HomeContent(onOpenAiCoordinator: () => jumpToPage(1)),
          const AiCoordinatorScreen(),
          const DiscoverScreen(),
          const NotificationScreen(),
          const ProfileScreen(),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: jumpToPage,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smart_toy_outlined),
            activeIcon: Icon(Icons.smart_toy),
            label: 'AI Assistant',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// HOME CONTENT
// ==========================================

class HomeContent extends StatelessWidget {
  final VoidCallback onOpenAiCoordinator;

  const HomeContent({super.key, required this.onOpenAiCoordinator});

  // Coming Soon Message
  void showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$feature coming soon!')));
  }

  // Healthcare Service Navigation
  void openService(BuildContext context, String service) {
    switch (service) {
      case 'Find Hospitals':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HospitalScreen()),
        );
        break;

      case 'Find Doctors':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DoctorScreen()),
        );
        break;

      case 'Lab Tests':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LabTestScreen()),
        );
        break;

      case 'Pharmacy':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PharmacyScreen()),
        );
        break;

      default:
        showComingSoon(context, service);
    }
  }

  // Appointment Navigation
  void openAppointments(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AppointmentScreen()),
    );
  }

  // Care Journey Navigation
  void openCareJourney(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CareJourneyScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Home Header
              HomeHeader(
                onNotificationTap: () {
                  showComingSoon(context, 'Notifications');
                },
              ),

              const SizedBox(height: 24),

              // 2. AI Coordinator
              AiCoordinatorCard(onTap: onOpenAiCoordinator),

              const SizedBox(height: 28),

              // 3. Healthcare Services
              HealthcareServices(
                onServiceTap: (service) {
                  openService(context, service);
                },
              ),

              const SizedBox(height: 28),

              // 4. Upcoming Appointment
              UpcomingAppointmentCard(
                onViewAll: () {
                  openAppointments(context);
                },
              ),

              const SizedBox(height: 28),

              // 5. Care Journey
              CareJourneyCard(
                onTap: () {
                  openCareJourney(context);
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
