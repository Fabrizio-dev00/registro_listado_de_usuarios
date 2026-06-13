import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  /// Presenta el registro como una hoja modal estilo iOS (sube desde abajo).
  static Future<void> present(BuildContext context) {
    return Navigator.of(context, rootNavigator: true).push(
      CupertinoPageRoute(
        fullscreenDialog: true,
        builder: (_) => const RegistroScreen(),
      ),
    );
  }

  static const _campos = [
    ('Nombre',   CupertinoIcons.person,                  TextInputType.name),
    ('Apellido', CupertinoIcons.person_crop_rectangle,   TextInputType.name),
    ('Teléfono', CupertinoIcons.phone,                   TextInputType.phone),
    ('Ciudad',   CupertinoIcons.location_solid,          TextInputType.text),
  ];

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Registrar Persona',
      leading: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancelar', style: TextStyle(color: AppTheme.kAccent)),
      ),
      trailing: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Guardar',
            style: TextStyle(color: AppTheme.kAccent, fontWeight: FontWeight.w600)),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: GlassCard(
          child: Column(
            children: [
              ..._campos.map((c) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: AppTextField(
                      placeholder: c.$1,
                      icon: c.$2,
                      keyboardType: c.$3,
                    ),
                  )),
              const SizedBox(height: 8),
              AppButton(
                label: 'GUARDAR',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
