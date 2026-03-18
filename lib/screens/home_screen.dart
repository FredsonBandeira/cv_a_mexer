// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/stat_card.dart';
import '../widgets/mission_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("CV A MEXER", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Stats
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text("Olá, ${user['name']}!", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      StatCard(label: 'XP', value: '${user['xp']}', icon: Icons.star, color: AppColors.warning),
                      StatCard(label: 'Territórios', value: '${user['territories']}', icon: Icons.flag, color: AppColors.primary),
                      StatCard(label: 'Coins', value: '${user['coins']}', icon: Icons.attach_money, color: AppColors.success),
                    ],
                  ),
                ],
              ),
            ),
            
            // Call to Action
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                text: "Começar a Conquistar",
                onPressed: () {
                   // Navegação futura para o mapa
                },
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Missions List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Missões Ativas", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextButton(onPressed: () {}, child: const Text("Ver todas"))
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: MockData.missions.length,
              itemBuilder: (context, index) {
                return MissionCard(mission: MockData.missions[index]);
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}