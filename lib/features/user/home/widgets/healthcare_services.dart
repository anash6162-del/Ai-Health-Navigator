import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class HealthcareServices extends StatelessWidget {
  final Function(String) onServiceTap;

  const HealthcareServices({super.key, required this.onServiceTap});

  Widget serviceCard(IconData icon, String title) {
    return InkWell(
      onTap: () => onServiceTap(title),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Healthcare Services',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            serviceCard(Icons.local_hospital_outlined, 'Find Hospitals'),
            serviceCard(Icons.medical_services_outlined, 'Find Doctors'),
            serviceCard(Icons.science_outlined, 'Lab Tests'),
            serviceCard(Icons.local_pharmacy_outlined, 'Pharmacy'),
          ],
        ),
      ],
    );
  }
}
