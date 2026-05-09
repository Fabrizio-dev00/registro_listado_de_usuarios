import 'package:flutter/material.dart';
import '../widgets/app_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        iconTheme: const IconThemeData(color: Color(0xFFFF2D6F)),
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const Text('Bienvenido 👋',
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Gestiona tu información desde el menú.',
                style: TextStyle(color: Color(0xFF9999BB), fontSize: 14)),
            const SizedBox(height: 32),
            QuickCard(
              icon: Icons.people_outline,
              label: 'Registrar Persona',
              onTap: () => Navigator.pushNamed(context, '/registro'),
            ),
            const SizedBox(height: 12),
            QuickCard(
              icon: Icons.list_alt_outlined,
              label: 'Listar Personas',
              onTap: () => Navigator.pushNamed(context, '/lista'),
            ),
          ],
        ),
      ),
    );
  }
}