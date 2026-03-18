// lib/models/user_model.dart
class UserModel {
  final String name;
  final int level;
  final int xp;
  final int xpToNextLevel;
  final int territories;
  final int steps;
  final int coins;

  UserModel({
    required this.name,
    required this.level,
    required this.xp,
    required this.xpToNextLevel,
    required this.territories,
    required this.steps,
    required this.coins,
  });

  // Getter para calcular progresso de nível
  double get levelProgress => xp / xpToNextLevel;
  
  // Factory para criar a partir de Map (útil para JSON futuro)
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] as String,
      level: map['level'] as int,
      xp: map['xp'] as int,
      xpToNextLevel: map['xpToNextLevel'] as int,
      territories: map['territories'] as int,
      steps: map['steps'] as int,
      coins: map['coins'] as int,
    );
  }
}