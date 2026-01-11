import 'package:flutter/material.dart';

import '../accueil/page_accueil.dart';
import '../saison/page_saison.dart';
import '../billets/page_mes_billets.dart';
import '../actualites/page_actualites.dart';
import '../menu/page_menu.dart';

import 'barre_navigation.dart';
import 'menu_tiroir.dart';

class PageShell extends StatefulWidget {
  const PageShell({super.key});

  @override
  State<PageShell> createState() => _PageShellState();
}

class _PageShellState extends State<PageShell> {
  int _index = 0;

  final List<Widget> _pages = const [
    PageAccueil(),
    PageSaison(),
    PageMesBillets(),
    PageActualites(),
    PageMenu(),
  ];

  void _allerOnglet(int index) {
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuTiroir(allerOnglet: _allerOnglet),

      // Garde les pages vivantes (pas de rebuild complet à chaque onglet)
      body: IndexedStack(
        index: _index,
        children: _pages,
      ),

      bottomNavigationBar: BarreNavigation(
        indexActuel: _index,
        surChangement: _allerOnglet,
      ),
    );
  }
}
