import 'dart:ui';
import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';

/// Scaffold base con barra de navegación fija (o sin barra).
/// Aplica el degradado de fondo. Se usa en login y en modales (registro).
class AppScaffold extends StatelessWidget {
  final String? title;
  final Widget? leading;
  final Widget? trailing;
  final Widget child;
  final bool showNavBar;

  const AppScaffold({
    super.key,
    this.title,
    this.leading,
    this.trailing,
    required this.child,
    this.showNavBar = true,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
      child: CupertinoPageScaffold(
        backgroundColor: const Color(0x00000000),
        navigationBar: showNavBar
            ? CupertinoNavigationBar(
                backgroundColor: AppTheme.kBgTop.withValues(alpha: 0.55),
                border: Border(bottom: BorderSide(color: AppTheme.glassBorder(0.10))),
                leading: leading,
                trailing: trailing,
                middle: title == null ? null : Text(title!),
              )
            : null,
        child: SafeArea(child: child),
      ),
    );
  }
}

/// Scaffold con título grande estilo iOS (se encoge al hacer scroll).
/// Recibe directamente la lista de slivers del contenido.
class AppSliverScaffold extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final List<Widget> slivers;

  const AppSliverScaffold({
    super.key,
    required this.title,
    this.trailing,
    required this.slivers,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
      child: CupertinoPageScaffold(
        backgroundColor: const Color(0x00000000),
        child: CustomScrollView(
          slivers: [
            CupertinoSliverNavigationBar(
              largeTitle: Text(title),
              backgroundColor: AppTheme.kBgTop.withValues(alpha: 0.55),
              border: Border(bottom: BorderSide(color: AppTheme.glassBorder(0.10))),
              trailing: trailing,
            ),
            ...slivers,
          ],
        ),
      ),
    );
  }
}

/// Tarjeta de vidrio esmerilado (glassmorphism).
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.radius = 24,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: AppTheme.glass(0.08),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: AppTheme.glassBorder(0.16)),
          ),
          child: child,
        ),
      ),
    );
  }
}

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppTheme.accentGradient,
            boxShadow: [
              BoxShadow(
                color: AppTheme.kAccent.withValues(alpha: 0.45),
                blurRadius: 28,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(CupertinoIcons.square_stack_3d_up_fill,
              color: CupertinoColors.white, size: 38),
        ),
        const SizedBox(height: 12),
        const Text(
          'your logo',
          style: TextStyle(
              color: AppTheme.kAccent,
              fontSize: 13,
              letterSpacing: 2,
              fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

/// Botón principal con degradado y sombra de acento.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const AppButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        borderRadius: BorderRadius.circular(30),
        onPressed: onPressed,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: AppTheme.accentGradient,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: AppTheme.kAccent.withValues(alpha: 0.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: CupertinoColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }
}

/// Pequeño "chip" con ícono sobre degradado de acento.
class AccentIcon extends StatelessWidget {
  final IconData icon;
  final double size;
  final double padding;

  const AccentIcon({super.key, required this.icon, this.size = 22, this.padding = 11});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        gradient: AppTheme.accentGradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppTheme.kAccent.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: CupertinoColors.white, size: size),
    );
  }
}

/// Campo de texto estilo iOS con relleno translúcido e ícono a la izquierda.
class AppTextField extends StatelessWidget {
  final String placeholder;
  final IconData? icon;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final bool obscureText;
  final TextEditingController? controller;

  const AppTextField({
    super.key,
    required this.placeholder,
    this.icon,
    this.suffix,
    this.keyboardType,
    this.obscureText = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      controller: controller,
      placeholder: placeholder,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: const TextStyle(color: CupertinoColors.white),
      placeholderStyle: const TextStyle(color: AppTheme.kHint),
      cursorColor: AppTheme.kAccent,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 6),
      decoration: BoxDecoration(
        color: AppTheme.glass(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.glassBorder(0.12)),
      ),
      prefix: icon == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(left: 14, right: 8),
              child: Icon(icon, color: AppTheme.kAccent, size: 20),
            ),
      suffix: suffix,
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
      child: GlassCard(
        radius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        child: Row(
          children: [
            AccentIcon(icon: icon),
            const SizedBox(width: 16),
            Text(label,
                style: const TextStyle(
                    color: CupertinoColors.white, fontSize: 15, fontWeight: FontWeight.w500)),
            const Spacer(),
            const Icon(CupertinoIcons.chevron_right, color: AppTheme.kMuted, size: 16),
          ],
        ),
      ),
    );
  }
}
