import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import 'home_screen.dart';
import 'lista_screen.dart';
import 'perfil_screen.dart';

/// Contenedor principal con barra de pestañas inferior estilo iOS.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final CupertinoTabController _controller = CupertinoTabController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
      child: CupertinoTabScaffold(
        controller: _controller,
        backgroundColor: const Color(0x00000000),
        tabBar: CupertinoTabBar(
          backgroundColor: AppTheme.kBgTop.withValues(alpha: 0.85),
          activeColor: AppTheme.kAccent,
          inactiveColor: AppTheme.kMuted,
          border: Border(top: BorderSide(color: AppTheme.glassBorder(0.10))),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.house),
              activeIcon: Icon(CupertinoIcons.house_fill),
              label: 'Inicio',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person_2),
              activeIcon: Icon(CupertinoIcons.person_2_fill),
              label: 'Personas',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person_crop_circle),
              activeIcon: Icon(CupertinoIcons.person_crop_circle_fill),
              label: 'Perfil',
            ),
          ],
        ),
        tabBuilder: (context, index) {
          return CupertinoTabView(
            builder: (_) {
              switch (index) {
                case 0:
                  return HomeScreen(onIrAPersonas: () => _controller.index = 1);
                case 1:
                  return const ListaScreen();
                case 2:
                default:
                  return PerfilScreen(
                    persona: MockData.personas[0],
                    showLogout: true,
                  );
              }
            },
          );
        },
      ),
    );
  }
}
