import 'package:flutter/material.dart';

import '../../donnees/modele_match.dart';
import 'page_detail_match.dart';

import 'widgets/filtre_competition.dart';
import 'widgets/commutateur_matches.dart';
import 'widgets/carte_match.dart';
import 'widgets/titre_groupe.dart';

class PageSaison extends StatefulWidget {
  const PageSaison({super.key});

  @override
  State<PageSaison> createState() => _PageSaisonState();
}

class _PageSaisonState extends State<PageSaison> {
  final List<String> _competitions = const ["Tout", "Ligue 1", "Coupe", "Europe"];
  String _competitionSelectionnee = "Tout";
  bool _afficherAVenir = true;

  @override
  Widget build(BuildContext context) {
    // =========================
    // DONNÉES (MatchOM) GROUPÉES
    // =========================
    final groupesAVenir = <String, List<MatchOM>>{
      "Dim 21 Jan": const [
        MatchOM(
          competition: "Ligue 1",
          date: "Dim 21 Jan",
          heure: "20:45",
          equipeDomicile: "OM",
          equipeExterieure: "FC Nantes",
          logoDomicile: "assets/logo/logo_om.png",
          logoExterieure: "assets/logo/logo_nante.png",
          stade: "Stade Vélodrome",
          diffuseur: "Prime Video",
        ),
      ],
      "Sam 27 Jan": const [
        MatchOM(
          competition: "Ligue 1",
          date: "Sam 27 Jan",
          heure: "17:00",
          equipeDomicile: "OM",
          equipeExterieure: "Monaco",
          logoExterieure: "assets/logo/logo_monaco.jpg",
          logoDomicile: "assets/logo/logo_om.png",
          stade: "Stade Vélodrome",
          diffuseur: "Canal+",
        ),
      ],
      "Mer 31 Jan": const [
        MatchOM(
          competition: "Coupe",
          date: "Mer 31 Jan",
          heure: "21:00",
          equipeDomicile: "Nice",
          equipeExterieure: "OM",
          logoExterieure: "assets/logo/logo_om.png",
          logoDomicile: "assets/logo/logo_nice.png",
          stade: "Allianz Riviera",
          diffuseur: "beIN Sports",
        ),
      ],
    };

    final groupesResultats = <String, List<MatchOM>>{
      "Dim 14 Jan": const [
        MatchOM(
          competition: "Ligue 1",
          date: "Dim 14 Jan",
          heure: "20:45",
          equipeDomicile: "OM",
          equipeExterieure: "Rennes",
          logoDomicile: "assets/logo/logo_om.png",
          logoExterieure: "assets/logo/logo_rennes.jpg",
          score: "2 - 1",
          stade: "Stade Vélodrome",
        ),
      ],
      "Sam 06 Jan": const [
        MatchOM(
          competition: "Ligue 1",
          date: "Sam 06 Jan",
          heure: "17:00",
          equipeDomicile: "Lyon",
          equipeExterieure: "OM",
          logoExterieure: "assets/logo/logo_om.png",
          logoDomicile: "assets/logo/logo_lyon.png",
          score: "1 - 1",
          stade: "Groupama Stadium",
        ),
      ],
    };

    final groupes = _afficherAVenir ? groupesAVenir : groupesResultats;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Saison",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),

          // =========================
          // FILTRE COMPÉTITION
          // =========================
          FiltreCompetition(
            competitions: _competitions,
            selection: _competitionSelectionnee,
            surChangement: (val) => setState(() => _competitionSelectionnee = val),
          ),
          const SizedBox(height: 12),

          // =========================
          // SWITCH À VENIR / RÉSULTATS
          // =========================
          CommutateurMatches(
            afficherAVenir: _afficherAVenir,
            surAVenir: () => setState(() => _afficherAVenir = true),
            surResultats: () => setState(() => _afficherAVenir = false),
          ),
          const SizedBox(height: 16),

          // =========================
          // LISTE GROUPÉE
          // =========================
          for (final entree in groupes.entries) ...[
            TitreGroupe(texte: entree.key),

            ...entree.value.map((m) {
              return CarteMatch(
                competition: m.competition,
                date: m.date,
                heure: m.heure,
                equipeDomicile: m.equipeDomicile,
                equipeExterieure: m.equipeExterieure,
                logoDomicile: m.logoDomicile,
                logoExterieure: m.logoExterieure,
                score: m.score,
                stade: m.stade,
                diffuseur: m.diffuseur,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PageDetailMatch(match: m),
                    ),
                  );
                },
              );
            }),
          ],
        ],
      ),
    );
  }
}
