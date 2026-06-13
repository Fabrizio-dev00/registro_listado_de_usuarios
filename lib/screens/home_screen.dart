import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import 'registro_screen.dart';

class HomeScreen extends StatelessWidget {
  /// Llamado al pulsar "Listar Personas" para cambiar a la pestaña Personas.
  final VoidCallback onIrAPersonas;

  const HomeScreen({super.key, required this.onIrAPersonas});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;

    return AppSliverScaffold(
      title: 'Inicio',
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(24, 8, 24, bottom + 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const Text('Bienvenido 👋',
                  style: TextStyle(
                      color: CupertinoColors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('Gestiona tu información desde las pestañas.',
                  style: TextStyle(color: AppTheme.kMuted, fontSize: 14)),
              const SizedBox(height: 28),
              QuickCard(
                icon: CupertinoIcons.person_2_fill,
                label: 'Registrar Persona',
                onTap: () => RegistroScreen.present(context),
              ),
              const SizedBox(height: 14),
              QuickCard(
                icon: CupertinoIcons.list_bullet,
                label: 'Listar Personas',
                onTap: onIrAPersonas,
              ),
            ]),
          ),
        ),
      ],
    );
  }
}
