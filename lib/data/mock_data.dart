// lib/data/mock_data.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class MockData {
  static final currentUser = {
    'name': 'João Silva',
    'level': 5,
    'xp': 1250,
    'xpToNextLevel': 2000,
    'territories': 3,
    'steps': 15420,
    'coins': 50,
  };

  static final territories = [
    {
      'id': 1,
      'name': 'Plateau Central',
      'status': 'Conquistado',
      'statusColor': AppColors.success,
      'progress': 100.0,
      'owner': 'João Silva',
    },
    {
      'id': 2,
      'name': 'Parque da Cidade',
      'status': 'Vulnerável',
      'statusColor': AppColors.warning,
      'progress': 75.0,
      'owner': 'Maria Santos',
    },
    {
      'id': 3,
      'name': 'Zona Industrial',
      'status': 'Neutro',
      'statusColor': AppColors.neutral,
      'progress': 0.0,
      'owner': 'Ninguém',
    },
  ];

  static final missions = [
    {
      'id': 1,
      'title': 'Corredor Matinal',
      'description': 'Corra 3km antes das 8h',
      'xpReward': 100,
      'coinReward': 10,
      'status': 'Em Progresso',
      'progress': 60,
      'color': AppColors.primary,
    },
    {
      'id': 2,
      'title': 'Desafio da Escada',
      'description': 'Suba 500 degraus',
      'xpReward': 50,
      'coinReward': 5,
      'status': 'Completo',
      'progress': 100,
      'color': AppColors.success,
    },
    {
      'id': 3,
      'title': 'Explorador Noturno',
      'description': 'Caminhe 2km à noite',
      'xpReward': 200,
      'coinReward': 20,
      'status': 'Bloqueado',
      'progress': 0,
      'color': AppColors.neutral,
    },
  ];
}