import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  static const _campos = [
    ('Nombre',   Icons.person_outline,        TextInputType.name),
    ('Apellido', Icons.badge_outlined,         TextInputType.name),
    ('Teléfono', Icons.phone_outlined,         TextInputType.phone),
    ('Ciudad',   Icons.location_city_outlined, TextInputType.text),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar Persona',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        iconTheme: const IconThemeData(color: AppTheme.kPink),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.kSurface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              ..._campos.map((c) => Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  keyboardType: c.$3,
                  decoration: InputDecoration(
                    labelText: c.$1,
                    suffixIcon: Icon(c.$2, size: 20),
                  ),
                ),
              )),
              const SizedBox(height: 8),
              PinkButton(
                label: 'GUARDAR',
                onPressed: () => Navigator.pushNamed(context, '/lista'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}