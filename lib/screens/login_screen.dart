import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showNavBar: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
        child: Column(
          children: [
            const SizedBox(height: 24),
            const LogoWidget(),
            const SizedBox(height: 40),
            GlassCard(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Login',
                    style: TextStyle(
                      color: CupertinoColors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 48,
                    height: 3,
                    decoration: BoxDecoration(
                      gradient: AppTheme.accentGradient,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const AppTextField(
                    placeholder: 'Email Address',
                    icon: CupertinoIcons.mail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 18),
                  AppTextField(
                    placeholder: 'Password',
                    icon: CupertinoIcons.lock,
                    obscureText: _obscure,
                    suffix: CupertinoButton(
                      padding: const EdgeInsets.only(right: 8),
                      onPressed: () => setState(() => _obscure = !_obscure),
                      child: Icon(
                        _obscure ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
                        color: AppTheme.kMuted,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  AppButton(
                    label: 'Login',
                    onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
