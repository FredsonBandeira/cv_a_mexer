// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../utils/app_colors.dart';
import '../widgets/stat_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Perfil")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primary.withOpacity(0.1),
              child: const Icon(Icons.person, size: 50, color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            // ✅ CAST PARA STRING
            Text(user['name'] as String, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("Nível ${user['level']}", style: const TextStyle(color: AppColors.neutral)),
            
            const SizedBox(height: 30),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // ✅ .toString() para valores numéricos
                  Expanded(child: StatCard(label: 'Territórios', value: '${user['territories']}', icon: Icons.place)),
                  const SizedBox(width: 12),
                  Expanded(child: StatCard(label: 'Passos', value: '${user['steps']}', icon: Icons.directions_walk)),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Configurações"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.help_outline),
              title: const Text("Ajuda e Suporte"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.error),
              title: const Text("Sair", style: TextStyle(color: AppColors.error)),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}