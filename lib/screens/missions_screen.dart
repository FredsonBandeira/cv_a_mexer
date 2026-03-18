// lib/screens/missions_screen.dart
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../widgets/mission_card.dart';

class MissionsScreen extends StatelessWidget {
  const MissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Minhas Missões")),
      body: ListView.builder(
        itemCount: MockData.missions.length,
        itemBuilder: (context, index) {
          return MissionCard(mission: MockData.missions[index]);
        },
      ),
    );
  }
}