import 'package:flutter/material.dart';

/// Couleurs principales de l’Olympique de Marseille
const Color couleurPrincipaleOM = Color(0xFF00A3D9);
const Color couleurFondClair = Color(0xFFF4F7FA);

/// Thème clair
final ThemeData themeClairOM = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: couleurFondClair,
  colorScheme: ColorScheme.fromSeed(
    seedColor: couleurPrincipaleOM,
    brightness: Brightness.light,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    foregroundColor: Colors.black,
  ),
);

/// Thème sombre (pour plus tard)
final ThemeData themeSombreOM = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: couleurPrincipaleOM,
    brightness: Brightness.dark,
  ),
);
