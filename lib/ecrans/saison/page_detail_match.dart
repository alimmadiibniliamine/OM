import 'package:flutter/material.dart';
import '../../donnees/modele_match.dart';

class PageDetailMatch extends StatelessWidget {
  final MatchOM match;

  const PageDetailMatch({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context) {
    final String scoreOuVs = match.score ?? "vs";

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 220,
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: _BoutonRond(
              icone: Icons.arrow_back,
              onTap: () => Navigator.pop(context),
            ),
            actions: [
              _BoutonRond(
                icone: Icons.share_outlined,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Partager (à brancher)")),
                  );
                },
              ),
              const SizedBox(width: 10),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _HeaderVisuel(
                titre: match.competition,
                sousTitre: "${match.date} • ${match.heure}",
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Carte principale match
                  _CarteResumeMatch(
                    match: match,
                    scoreOuVs: scoreOuVs,
                  ),

                  const SizedBox(height: 14),

                  // Chips info
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _ChipInfo(
                        icone: Icons.emoji_events_outlined,
                        texte: match.competition,
                      ),
                      if (match.stade != null)
                        _ChipInfo(
                          icone: Icons.stadium_outlined,
                          texte: match.stade!,
                        ),
                      if (match.diffuseur != null)
                        _ChipInfo(
                          icone: Icons.tv,
                          texte: match.diffuseur!,
                        ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Actions
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Billetterie (à brancher)")),
                            );
                          },
                          icon: const Icon(Icons.confirmation_number_outlined),
                          label: const Text("Billetterie"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Calendrier (à brancher)")),
                            );
                          },
                          icon: const Icon(Icons.calendar_month_outlined),
                          label: const Text("Calendrier"),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Sections
                  const _TitreSection("Informations"),
                  const SizedBox(height: 10),
                  _CarteSection(
                    enfant: Column(
                      children: [
                        _LigneInfo(
                          icone: Icons.calendar_month_outlined,
                          titre: "Date & heure",
                          valeur: "${match.date} • ${match.heure}",
                        ),
                        const SizedBox(height: 10),
                        _LigneInfo(
                          icone: Icons.stadium_outlined,
                          titre: "Stade",
                          valeur: match.stade ?? "Non défini",
                        ),
                        const SizedBox(height: 10),
                        _LigneInfo(
                          icone: Icons.tv,
                          titre: "Diffuseur",
                          valeur: match.diffuseur ?? "Non défini",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  const _TitreSection("Statistiques (démo)"),
                  const SizedBox(height: 10),
                  _CarteSection(
                    enfant: Column(
                      children: const [
                        _LigneStat(titre: "Possession", gauche: "56%", droite: "44%"),
                        SizedBox(height: 10),
                        _LigneStat(titre: "Tirs", gauche: "14", droite: "9"),
                        SizedBox(height: 10),
                        _LigneStat(titre: "Tirs cadrés", gauche: "6", droite: "3"),
                        SizedBox(height: 10),
                        _LigneStat(titre: "Corners", gauche: "7", droite: "4"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  const _TitreSection("Compositions (démo)"),
                  const SizedBox(height: 10),
                  _CarteSection(
                    enfant: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          match.equipeDomicile,
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 6),
                        const Text("Gardien, Défenseur, Milieu, Attaquant..."),
                        const SizedBox(height: 12),
                        Text(
                          match.equipeExterieure,
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 6),
                        const Text("Gardien, Défenseur, Milieu, Attaquant..."),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =======================
// WIDGETS UI
// =======================

class _HeaderVisuel extends StatelessWidget {
  final String titre;
  final String sousTitre;

  const _HeaderVisuel({
    required this.titre,
    required this.sousTitre,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Image de fond (placeholder: tu peux mettre un asset stade si tu veux)
        Container(
          color: Colors.black12,
          child: const Center(
            child: Icon(Icons.stadium_outlined, size: 70, color: Colors.black38),
          ),
        ),

        // Dégradé pour lisibilité
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.25),
                  Colors.black.withOpacity(0.75),
                ],
              ),
            ),
          ),
        ),

        // Texte
        Positioned(
          left: 16,
          right: 16,
          bottom: 18,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titre,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                sousTitre,
                style: const TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BoutonRond extends StatelessWidget {
  final IconData icone;
  final VoidCallback onTap;

  const _BoutonRond({
    required this.icone,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, top: 8, bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.35),
            shape: BoxShape.circle,
          ),
          child: Icon(icone, color: Colors.white),
        ),
      ),
    );
  }
}

class _CarteResumeMatch extends StatelessWidget {
  final MatchOM match;
  final String scoreOuVs;

  const _CarteResumeMatch({
    required this.match,
    required this.scoreOuVs,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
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
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _EquipeResume(
                  nom: match.equipeDomicile,
                  logo: match.logoDomicile,
                  alignGauche: true,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  scoreOuVs,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _EquipeResume(
                  nom: match.equipeExterieure,
                  logo: match.logoExterieure,
                  alignGauche: false,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            "${match.date} • ${match.heure}",
            style: const TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _EquipeResume extends StatelessWidget {
  final String nom;
  final String? logo;
  final bool alignGauche;

  const _EquipeResume({
    required this.nom,
    required this.logo,
    required this.alignGauche,
  });

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      _LogoPetit(logo: logo),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          nom,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: alignGauche ? TextAlign.left : TextAlign.right,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
    ];

    return Row(children: alignGauche ? children : children.reversed.toList());
  }
}

class _LogoPetit extends StatelessWidget {
  final String? logo;

  const _LogoPetit({required this.logo});

  @override
  Widget build(BuildContext context) {
    if (logo == null) {
      return Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: Colors.black12,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.shield_outlined, size: 16, color: Colors.black38),
      );
    }

    return Image.asset(
      logo!,
      width: 28,
      height: 28,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.broken_image, size: 16, color: Colors.black38),
        );
      },
    );
  }
}

class _ChipInfo extends StatelessWidget {
  final IconData icone;
  final String texte;

  const _ChipInfo({
    required this.icone,
    required this.texte,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, size: 16),
          const SizedBox(width: 8),
          Text(
            texte,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _TitreSection extends StatelessWidget {
  final String texte;

  const _TitreSection(this.texte);

  @override
  Widget build(BuildContext context) {
    return Text(
      texte,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
    );
  }
}

class _CarteSection extends StatelessWidget {
  final Widget enfant;

  const _CarteSection({required this.enfant});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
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
      child: enfant,
    );
  }
}

class _LigneInfo extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String valeur;

  const _LigneInfo({
    required this.icone,
    required this.titre,
    required this.valeur,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icone, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titre,
                style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 2),
              Text(
                valeur,
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LigneStat extends StatelessWidget {
  final String titre;
  final String gauche;
  final String droite;

  const _LigneStat({
    required this.titre,
    required this.gauche,
    required this.droite,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 50,
          child: Text(gauche, style: const TextStyle(fontWeight: FontWeight.w900)),
        ),
        Expanded(
          child: Text(
            titre,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w800),
          ),
        ),
        SizedBox(
          width: 50,
          child: Text(
            droite,
            textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
        ),
      ],
    );
  }
}
