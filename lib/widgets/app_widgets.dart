import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppTheme.kPink.withOpacity(0.15),
            border: Border.all(color: AppTheme.kPink.withOpacity(0.4), width: 2),
          ),
          child: const Icon(Icons.layers_rounded, color: AppTheme.kPink, size: 36),
        ),
        const SizedBox(height: 8),
        const Text(
          'your logo',
          style: TextStyle(color: AppTheme.kPink, fontSize: 13, letterSpacing: 1),
        ),
      ],
    );
  }
}

class PinkButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const PinkButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(onPressed: onPressed, child: Text(label)),
    );
  }
}

class QuickCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const QuickCard({super.key, required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: AppTheme.kSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.kPink.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.kPink.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppTheme.kPink, size: 22),
            ),
            const SizedBox(width: 16),
            Text(label,
                style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, color: AppTheme.kMuted, size: 14),
          ],
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.kSurface,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [AppTheme.kPink, Color(0xFFFF6B9D)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Icon(Icons.person, color: Colors.white, size: 28),
                  ),
                  const SizedBox(height: 12),
                  const Text('Fabrizio J.',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                  const Text('fabrizio@tecsup.edu.pe',
                      style: TextStyle(color: AppTheme.kMuted, fontSize: 12)),
                ],
              ),
            ),
            Divider(color: Colors.white.withOpacity(0.1), indent: 20, endIndent: 20),
            const SizedBox(height: 8),
            _DrawerItem(
              icon: Icons.home_outlined,
              label: 'Home',
              onTap: () => Navigator.pop(context),
            ),
            _DrawerItem(
              icon: Icons.people_outline,
              label: 'Registrar Persona',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/registro');
              },
            ),
            _DrawerItem(
              icon: Icons.list_alt_outlined,
              label: 'Listar Personas',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/lista');
              },
            ),
            _DrawerItem(
              icon: Icons.person_outline,
              label: 'Profile',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/perfil');
              },
            ),
            const Spacer(),
            Divider(color: Colors.white.withOpacity(0.1), indent: 20, endIndent: 20),
            _DrawerItem(
              icon: Icons.logout,
              label: 'Cerrar sesión',
              muted: true,
              onTap: () => Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool muted;

  const _DrawerItem({required this.icon, required this.label, required this.onTap, this.muted = false});

  @override
  Widget build(BuildContext context) {
    final color = muted ? AppTheme.kMuted : AppTheme.kPink;
    final textColor = muted ? AppTheme.kMuted : Colors.white;
    return ListTile(
      leading: Icon(icon, color: color, size: 22),
      title: Text(label, style: TextStyle(color: textColor, fontSize: 14)),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      dense: true,
    );
  }
}