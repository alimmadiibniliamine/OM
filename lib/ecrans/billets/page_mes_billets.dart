import 'package:flutter/material.dart';

class PageMesBillets extends StatelessWidget {
  const PageMesBillets({super.key});

  @override
  Widget build(BuildContext context) {
    final billets = <BilletMatch>[
      const BilletMatch(
        competition: "Ligue 1",
        date: "Dim 21 Jan",
        heure: "20:45",
        equipeDomicile: "OM",
        equipeExterieure: "FC Nantes",
        stade: "Stade Vélodrome",
        porte: "Porte A",
        bloc: "Bloc 12",
        place: "Rang 4 • Siège 18",
        statut: StatutBillet.valide,
      ),
      const BilletMatch(
        competition: "Ligue 1",
        date: "Sam 27 Jan",
        heure: "17:00",
        equipeDomicile: "OM",
        equipeExterieure: "Monaco",
        stade: "Stade Vélodrome",
        porte: "Porte C",
        bloc: "Bloc 05",
        place: "Rang 2 • Siège 09",
        statut: StatutBillet.valide,
      ),
      const BilletMatch(
        competition: "Coupe",
        date: "Mer 31 Jan",
        heure: "21:00",
        equipeDomicile: "OM",
        equipeExterieure: "Nice",
        stade: "Stade Vélodrome",
        porte: "Porte B",
        bloc: "Bloc 08",
        place: "Rang 1 • Siège 03",
        statut: StatutBillet.utilise,
      ),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Mes billets",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              _BadgeCompteur(
                titre: "Valides",
                valeur: billets.where((b) => b.statut == StatutBillet.valide).length,
              ),
              const SizedBox(width: 10),
              _BadgeCompteur(
                titre: "Utilisés",
                valeur: billets.where((b) => b.statut == StatutBillet.utilise).length,
              ),
            ],
          ),
          const SizedBox(height: 16),

          ...billets.map((b) => _CarteBillet(billet: b)),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// =========================
// MODELE SIMPLE (LOCAL)
// =========================

enum StatutBillet { valide, utilise }

class BilletMatch {
  final String competition;
  final String date;
  final String heure;
  final String equipeDomicile;
  final String equipeExterieure;
  final String stade;

  final String porte;
  final String bloc;
  final String place;

  final StatutBillet statut;

  const BilletMatch({
    required this.competition,
    required this.date,
    required this.heure,
    required this.equipeDomicile,
    required this.equipeExterieure,
    required this.stade,
    required this.porte,
    required this.bloc,
    required this.place,
    required this.statut,
  });
}

// =========================
// UI
// =========================

class _BadgeCompteur extends StatelessWidget {
  final String titre;
  final int valeur;

  const _BadgeCompteur({
    required this.titre,
    required this.valeur,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                titre,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Colors.black54,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                "$valeur",
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CarteBillet extends StatelessWidget {
  final BilletMatch billet;

  const _CarteBillet({required this.billet});

  @override
  Widget build(BuildContext context) {
    final estValide = billet.statut == StatutBillet.valide;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              color: estValide ? Colors.black87 : Colors.black54,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      billet.competition,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  _StatutBillet(estValide: estValide),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _Equipe(nom: billet.equipeDomicile, alignGauche: true),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text(
                          "vs",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Equipe(nom: billet.equipeExterieure, alignGauche: false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.calendar_month_outlined, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        "${billet.date} • ${billet.heure}",
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.stadium_outlined, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          billet.stade,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),
                  const Divider(height: 1),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(child: _MiniInfo(titre: "Porte", valeur: billet.porte)),
                      const SizedBox(width: 10),
                      Expanded(child: _MiniInfo(titre: "Bloc", valeur: billet.bloc)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _MiniInfo(titre: "Place", valeur: billet.place),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Center(
                            child: Icon(Icons.qr_code_2, size: 44),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: estValide
                            ? () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Billet affiché (démo)")),
                          );
                        }
                            : null,
                        child: const Text("Afficher"),
                      ),
                    ],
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

class _Equipe extends StatelessWidget {
  final String nom;
  final bool alignGauche;

  const _Equipe({
    required this.nom,
    required this.alignGauche,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      nom,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: alignGauche ? TextAlign.left : TextAlign.right,
      style: const TextStyle(fontWeight: FontWeight.w700),
    );
  }
}

class _MiniInfo extends StatelessWidget {
  final String titre;
  final String valeur;

  const _MiniInfo({
    required this.titre,
    required this.valeur,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Text(
            "$titre : ",
            style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w700),
          ),
          Expanded(
            child: Text(
              valeur,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatutBillet extends StatelessWidget {
  final bool estValide;

  const _StatutBillet({required this.estValide});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        estValide ? "Valide" : "Utilisé",
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}
