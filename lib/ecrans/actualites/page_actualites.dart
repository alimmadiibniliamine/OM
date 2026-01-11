import 'package:flutter/material.dart';

import '../../donnees/modele_actualite.dart';
import 'page_detail_actualite.dart';
import 'widgets/carte_actualite.dart';

class PageActualites extends StatelessWidget {
  const PageActualites({super.key});

  @override
  Widget build(BuildContext context) {
    // Données de démo (tu remplacerais par API/DB plus tard)
    final actualites = <ActualiteOM>[
      const ActualiteOM(
        id: "a1",
        categorie: "Club",
        titre: "Point médical avant la prochaine journée",
        date: "Aujourd’hui",
        image: "assets/images/article_1.png",
        contenu:
        "Contenu de démonstration.\n\n"
            "Ici tu mets le texte complet de l’article.\n"
            "Plus tard, tu remplaceras ce contenu par une API ou une base de données.\n\n"
            "Tu peux écrire plusieurs paragraphes pour simuler un vrai article.",
      ),
      const ActualiteOM(
        id: "a2",
        categorie: "Équipe pro",
        titre: "Conférence de presse : le groupe et les objectifs",
        date: "Hier",
        image: "assets/images/article_2.png",
        contenu:
        "Contenu de démonstration.\n\n"
            "Résumé de conférence, citations, analyse tactique, etc.\n"
            "Le but est d’avoir une page détail propre avec une image en header.",
      ),
      const ActualiteOM(
        id: "a3",
        categorie: "Centre de formation",
        titre: "Focus : les jeunes talents marseillais",
        date: "Il y a 3 jours",
        image: "assets/images/article_3.jpg",
        contenu:
        "Contenu de démonstration.\n\n"
            "Présentation des jeunes joueurs, parcours, performances.\n"
            "Tu peux remplacer l’image et le texte quand tu veux.",
      ),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Actualités",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),

          // Petite barre de recherche (UI seulement)
          TextField(
            decoration: InputDecoration(
              hintText: "Rechercher une actualité...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.black.withOpacity(0.05),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Liste d'articles
          ...actualites.map((a) {
            return CarteActualite(
              actualite: a,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PageDetailActualite(actualite: a),
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}
