import 'package:flutter/material.dart';

class CareJourneyCard extends StatelessWidget {
  final int completedSteps;
  final int totalSteps;
  final VoidCallback onTap;

  const CareJourneyCard({
    super.key,
    this.completedSteps = 1,
    this.totalSteps = 4,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final progress = totalSteps == 0
        ? 0.0
        : (completedSteps / totalSteps).clamp(0.0, 1.0);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.blue.shade100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your Care Journey',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(Icons.favorite, color: Colors.blue),
              ],
            ),

            const SizedBox(height: 12),

            const Text(
              'Your upcoming consultation',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 5),

            const Text(
              'Keep track of your healthcare journey.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),

            const SizedBox(height: 18),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Journey progress',
                  style: TextStyle(fontSize: 12),
                ),
                Text(
                  '$completedSteps of $totalSteps steps',
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 9),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: Colors.blue.shade50,
                valueColor: const AlwaysStoppedAnimation(
                  Colors.blue,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                'View Journey →',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}