import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/app_widgets.dart';

class PerfilScreen extends StatelessWidget {
  final Map<String, String> persona;

  /// Muestra el botón "Cerrar sesión" (cuando es la pestaña del usuario).
  final bool showLogout;

  const PerfilScreen({super.key, required this.persona, this.showLogout = false});

  static PerfilScreen defaultRoute() =>
      PerfilScreen(persona: MockData.personas[0]);

  @override
  Widget build(BuildContext context) {
    final initials = '${persona['nombre']![0]}${persona['apellido']![0]}';
    final bottom = MediaQuery.of(context).padding.bottom;

    final campos = [
      (CupertinoIcons.person,                'Nombre',   persona['nombre']!),
      (CupertinoIcons.person_crop_rectangle, 'Apellido', persona['apellido']!),
      (CupertinoIcons.phone,                 'Teléfono', persona['telefono']!),
      (CupertinoIcons.location_solid,        'Ciudad',   persona['ciudad']!),
    ];

    return AppSliverScaffold(
      title: 'Perfil',
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(24, 8, 24, bottom + 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Center(
                child: Container(
                  width: 96,
                  height: 96,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppTheme.accentGradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.kAccent.withValues(alpha: 0.4),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Text(initials,
                      style: const TextStyle(
                          color: CupertinoColors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Text('${persona['nombre']} ${persona['apellido']}',
                    style: const TextStyle(
                        color: CupertinoColors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 4),
              Center(
                child: Text(persona['ciudad']!,
                    style: const TextStyle(color: AppTheme.kMuted, fontSize: 13)),
              ),
              const SizedBox(height: 28),
              GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: campos.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final c = entry.value;
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          child: Row(
                            children: [
                              Icon(c.$1, color: AppTheme.kAccent, size: 20),
                              const SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(c.$2,
                                      style: const TextStyle(
                                          color: AppTheme.kMuted, fontSize: 12)),
                                  const SizedBox(height: 2),
                                  Text(c.$3,
                                      style: const TextStyle(
                                          color: CupertinoColors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (idx < campos.length - 1)
                          Container(
                            height: 1,
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            color: AppTheme.glassBorder(0.10),
                          ),
                      ],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 28),
              if (showLogout)
                AppButton(
                  label: 'CERRAR SESIÓN',
                  onPressed: () => _confirmLogout(context),
                )
              else
                AppButton(
                  label: 'GUARDAR',
                  onPressed: () => Navigator.of(context).pop(),
                ),
            ]),
          ),
        ),
      ],
    );
  }

  void _confirmLogout(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (sheetContext) => CupertinoActionSheet(
        title: const Text('Cerrar sesión'),
        message: const Text('¿Seguro que quieres salir de tu cuenta?'),
        actions: [
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.of(sheetContext).pop();
              Navigator.of(context, rootNavigator: true)
                  .pushNamedAndRemoveUntil('/', (_) => false);
            },
            child: const Text('Cerrar sesión'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.of(sheetContext).pop(),
          child: const Text('Cancelar'),
        ),
      ),
    );
  }
}
