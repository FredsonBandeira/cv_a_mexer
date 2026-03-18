// lib/screens/map_screen.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_button.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mapa")),
      body: Stack(
        children: [
          // Simulated Map Background
          Container(
            color: Colors.grey[300],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 64, color: Colors.grey[500]),
                  const SizedBox(height: 16),
                  Text("Google Maps Integration Here", style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            ),
          ),
          
          // Simulated Territories Overlay
          Positioned(
            top: 100, left: 50,
            child: _TerritoryMarker(color: AppColors.success, label: "Plateau"),
          ),
          Positioned(
            top: 250, right: 80,
            child: _TerritoryMarker(color: AppColors.warning, label: "Parque"),
          ),

          // Floating Controls
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
              children: [
                Expanded(
                  child: FloatingActionButton.extended(
                    heroTag: 'gps',
                    onPressed: () {},
                    icon: const Icon(Icons.gps_fixed),
                    label: const Text("Ativar GPS"),
                    backgroundColor: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FloatingActionButton.extended(
                    heroTag: 'missions',
                    onPressed: () {},
                    icon: const Icon(Icons.list),
                    label: const Text("Missões"),
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.text,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TerritoryMarker extends StatelessWidget {
  final Color color;
  final String label;
  const _TerritoryMarker({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
      ),
      child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}