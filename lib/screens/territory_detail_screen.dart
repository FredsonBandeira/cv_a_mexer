// lib/screens/territory_detail_screen.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/progress_bar.dart';

class TerritoryDetailScreen extends StatelessWidget {
  final Map<String, dynamic> territory;

  const TerritoryDetailScreen({super.key, required this.territory});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(territory['name'])),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Status", style: TextStyle(color: AppColors.neutral)),
                        Text(
                          territory['status'],
                          style: TextStyle(
                            color: territory['statusColor'],
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 60, height: 60,
                      decoration: BoxDecoration(
                        color: territory['statusColor'].withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.flag, color: territory['statusColor']),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            Text("Progresso de Conquista", style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ProgressBar(progress: territory['progress'], color: territory['statusColor']),
            Text("${territory['progress']}% Concluído", style: const TextStyle(color: AppColors.neutral)),
            
            const Spacer(),
            
            // Placeholder Mini Map
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(child: Text("Mini Mapa", style: TextStyle(color: Colors.grey[500]))),
            ),
            
            const SizedBox(height: 24),
            
            CustomButton(
              text: territory['status'] == 'Conquistado' ? "Defender Território" : "Conquistar Território",
              onPressed: () {},
              color: territory['statusColor'],
            ),
          ],
        ),
      ),
    );
  }
}