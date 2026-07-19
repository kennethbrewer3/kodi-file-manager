import 'package:flutter/material.dart';

import '../theme_controller.dart';

/// AppBar action that cycles light / dark / system theme.
class ThemeModeButton extends StatelessWidget {
  const ThemeModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeScope.of(context);
    return IconButton(
      tooltip: 'Theme: ${controller.label}',
      onPressed: controller.cycle,
      icon: Icon(controller.icon),
    );
  }
}
