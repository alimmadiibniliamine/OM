import 'package:flutter/material.dart';

import 'widgets/carrousel_vedette.dart';
import 'widgets/bandeau_prochain_match.dart';
import 'widgets/carte_prochain_match.dart';
import 'widgets/ligne_titre_section.dart';
import 'widgets/carte_contenu_horizontal.dart';

import '../videos/page_lecture_video.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    // ======================
    // CARROUSEL VEDETTES
    // ======================
    final vedettes = [
      const CarrouselItem(
        categorie: "Club",
        titre: "L’OM prépare le prochain choc au Vélodrome",
        image: "assets/images/vedette_1.png",
      ),
      const CarrouselItem(
        categorie: "Équipe pro",
        titre: "Conférence de presse : point sur le groupe",
        image: "assets/images/vedette_2.png",
      ),
      const CarrouselItem(
        categorie: "Billetterie",
        titre: "Ouverture des ventes pour le prochain match",
        image: "assets/images/vedette_3.png",
      ),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ======================
          // TITRE
          // ======================
          const Text(
            "Olympique de Marseille",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),

          // ======================
          // CARROUSEL
          // ======================
          CarrouselVedette(elements: vedettes),
          const SizedBox(height: 16),

          // ======================
          // BANDEAU MATCH
          // ======================
          const BandeauProchainMatch(
            texte: "Prochain match à domicile",
          ),
          const SizedBox(height: 12),

          // ======================
          // CARTE MATCH
          // ======================
          const CarteProchainMatch(
            competition: "Ligue 1",
            dateHeure: "Dim 20:45",
            equipeDomicile: "OM",
            equipeExterieure: "FC Nantes",
            diffuseur: "Prime Video",
          ),
          const SizedBox(height: 18),

          // ======================
          // ACTUALITÉS
          // ======================
          LigneTitreSection(
            titre: "Actualités",
            surVoirTout: () {},
          ),
          const SizedBox(height: 8),

          SizedBox(
            height: 210,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                CarteContenuHorizontal(
                  categorie: "Club",
                  titre: "Le point médical avant la prochaine journée",
                  image: "assets/images/article1.jpg",
                ),
                CarteContenuHorizontal(
                  categorie: "Équipe pro",
                  titre: "Les choix tactiques pour le match à venir",
                  image: "assets/images/article2.jpg",
                ),
                CarteContenuHorizontal(
                  categorie: "Centre de formation",
                  titre: "Focus sur les jeunes talents marseillais",
                  image: "assets/images/article_3.jpg",
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // ======================
          // VIDÉOS
          // ======================
          LigneTitreSection(
            titre: "Vidéos",
            surVoirTout: () {},
          ),
          const SizedBox(height: 8),

          SizedBox(
            height: 210,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PageLectureVideo(
                          cheminVideo: "assets/videos/video_1.mp4",
                        ),
                      ),
                    );
                  },
                  child: const CarteContenuHorizontal(
                    categorie: "Highlights",
                    titre: "Résumé : OM vs Nantes (5 min)",
                    image: "assets/images/article_1.png",
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PageLectureVideo(
                          cheminVideo: "assets/videos/video_2.mp4",
                        ),
                      ),
                    );
                  },
                  child: const CarteContenuHorizontal(
                    categorie: "Inside",
                    titre: "Dans les coulisses de l’entraînement",
                    image: "assets/images/article_2.png",
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PageLectureVideo(
                          cheminVideo: "assets/videos/video_3.mp4",
                        ),
                      ),
                    );
                  },
                  child: const CarteContenuHorizontal(
                    categorie: "Interview",
                    titre: "Parole au capitaine avant le match",
                    image: "assets/images/article3.jpg",
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
