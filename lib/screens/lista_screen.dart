import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';
import '../data/mock_data.dart';
import 'perfil_screen.dart';
import 'registro_screen.dart';

class ListaScreen extends StatelessWidget {
  const ListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final personas = MockData.personas;
    final bottom = MediaQuery.of(context).padding.bottom;

    return AppSliverScaffold(
      title: 'Personas',
      trailing: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => RegistroScreen.present(context),
        child: const Icon(CupertinoIcons.add, color: AppTheme.kAccent, size: 26),
      ),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, bottom + 16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) {
                final p = personas[i];
                final initials = '${p['nombre']![0]}${p['apellido']![0]}';
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      CupertinoPageRoute(builder: (_) => PerfilScreen(persona: p)),
                    ),
                    child: GlassCard(
                      radius: 18,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppTheme.accentGradient,
                            ),
                            child: Text(
                              initials,
                              style: const TextStyle(
                                  color: CupertinoColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${p['nombre']} ${p['apellido']}',
                                    style: const TextStyle(
                                        color: CupertinoColors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15)),
                                const SizedBox(height: 2),
                                Text(p['ciudad']!,
                                    style: const TextStyle(color: AppTheme.kMuted, fontSize: 12)),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(p['telefono']!,
                                  style: const TextStyle(
                                      color: AppTheme.kAccent,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13)),
                              const SizedBox(height: 4),
                              const Icon(CupertinoIcons.chevron_right,
                                  color: AppTheme.kMuted, size: 13),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              childCount: personas.length,
            ),
          ),
        ),
      ],
    );
  }
}
