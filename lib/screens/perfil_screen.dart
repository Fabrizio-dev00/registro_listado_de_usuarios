import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/app_widgets.dart';

class PerfilScreen extends StatelessWidget {
  final Map<String, String> persona;

  const PerfilScreen({super.key, required this.persona});

  static PerfilScreen defaultRoute() =>
      PerfilScreen(persona: MockData.personas[0]);

  @override
  Widget build(BuildContext context) {
    final initials = '${persona['nombre']![0]}${persona['apellido']![0]}';

    final campos = [
      (Icons.person_outline,        'Nombre',   persona['nombre']!),
      (Icons.badge_outlined,        'Apellido', persona['apellido']!),
      (Icons.phone_outlined,        'Teléfono', persona['telefono']!),
      (Icons.location_city_outlined,'Ciudad',   persona['ciudad']!),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        iconTheme: const IconThemeData(color: AppTheme.kPink),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 8),
            CircleAvatar(
              radius: 44,
              backgroundColor: AppTheme.kPink.withOpacity(0.2),
              child: Text(initials,
                  style: const TextStyle(
                      color: AppTheme.kPink, fontSize: 28, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            Text('${persona['nombre']} ${persona['apellido']}',
                style: const TextStyle(
                    color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(persona['ciudad']!,
                style: const TextStyle(color: AppTheme.kMuted, fontSize: 13)),
            const SizedBox(height: 28),
            Container(
              decoration: BoxDecoration(
                color: AppTheme.kSurface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: campos.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final c = entry.value;
                  return Column(
                    children: [
                      ListTile(
                        leading: Icon(c.$1, color: AppTheme.kPink, size: 20),
                        title: Text(c.$2,
                            style: const TextStyle(color: AppTheme.kMuted, fontSize: 12)),
                        subtitle: Text(c.$3,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      ),
                      if (idx < campos.length - 1)
                        Divider(
                          indent: 20,
                          endIndent: 20,
                          color: Colors.white.withOpacity(0.07),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
            PinkButton(
              label: 'GUARDAR',
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context, '/', (_) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}