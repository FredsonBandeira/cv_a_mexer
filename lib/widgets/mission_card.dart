// lib/widgets/mission_card.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'progress_bar.dart';

class MissionCard extends StatelessWidget {
  final Map<String, dynamic> mission;

  const MissionCard({super.key, required this.mission});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(mission['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: mission['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    mission['status'],
                    style: TextStyle(color: mission['color'], fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(mission['description'], style: const TextStyle(color: AppColors.neutral, fontSize: 14)),
            const SizedBox(height: 16),
            ProgressBar(progress: mission['progress'].toDouble(), color: mission['color']),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.star, color: AppColors.warning, size: 16),
                Text(" +${mission['xpReward']} XP", style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
                Icon(Icons.monetization_on, color: AppColors.success, size: 16),
                Text(" +${mission['coinReward']} Coins", style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}