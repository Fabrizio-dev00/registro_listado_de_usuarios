import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/registro_screen.dart';
import 'screens/lista_screen.dart';
import 'screens/perfil_screen.dart';
import 'data/mock_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MiniApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',
      routes: {
        '/':         (_) => const LoginScreen(),
        '/home':     (_) => const HomeScreen(),
        '/registro': (_) => const RegistroScreen(),
        '/lista':    (_) => const ListaScreen(),
        '/perfil':   (_) => PerfilScreen(persona: MockData.personas[0]),
      },
    );
  }
}