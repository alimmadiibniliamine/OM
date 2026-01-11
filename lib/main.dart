import 'package:flutter/material.dart';
import 'application/theme.dart';
import 'ecrans/shell/page_shell.dart';

void main() {
  runApp(const ApplicationOM());
}

class ApplicationOM extends StatelessWidget {
  const ApplicationOM({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Olympique de Marseille",
      theme: themeClairOM,
      darkTheme: themeSombreOM,
      themeMode: ThemeMode.light,
      home: const PageShell(),
    );
  }
}
