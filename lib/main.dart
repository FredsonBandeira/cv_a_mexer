// lib/main.dart - VERSÃO LIMPA
import 'package:flutter/material.dart';
import 'config/theme.dart';
import 'screens/login_screen.dart'; // ✅ Apenas importa o Login

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CV A MEXER',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(), // ✅ Ponto de entrada correto
    );
  }
}
// ❌ REMOVE TUDO ABAIXO DESTA LINHA (MainNavigation não pertence aqui)