import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class AiCoordinatorCard extends StatelessWidget {
  final VoidCallback onTap;

  const AiCoordinatorCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.white, size: 24),
              SizedBox(width: 10),
              Text(
                'AI Health Coordinator',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'How can I help you with your health today?',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(height: 18),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Ask your health question...',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                  Icon(Icons.send, color: AppColors.primary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
