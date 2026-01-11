import 'package:flutter/material.dart';

class CarteMatch extends StatelessWidget {
  final String competition;
  final String date;
  final String heure;

  final String equipeDomicile;
  final String equipeExterieure;

  final String? logoDomicile;
  final String? logoExterieure;

  final String? score;

  final String? stade;
  final String? diffuseur;

  final VoidCallback? onTap;

  const CarteMatch({
    super.key,
    required this.competition,
    required this.date,
    required this.heure,
    required this.equipeDomicile,
    required this.equipeExterieure,
    this.logoDomicile,
    this.logoExterieure,
    this.score,
    this.stade,
    this.diffuseur,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ligne haut
            Row(
              children: [
                Expanded(
                  child: Text(
                    competition,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
                Text(
                  "$date • $heure",
                  style: const TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Equipes
            Row(
              children: [
                Expanded(
                  child: _Equipe(
                    nom: equipeDomicile,
                    logo: logoDomicile,
                    alignGauche: true,
                  ),
                ),
                const SizedBox(width: 10),
                _Centre(score: score),
                const SizedBox(width: 10),
                Expanded(
                  child: _Equipe(
                    nom: equipeExterieure,
                    logo: logoExterieure,
                    alignGauche: false,
                  ),
                ),
              ],
            ),

            // Infos bas
            if (stade != null || diffuseur != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  if (stade != null) ...[
                    const Icon(Icons.stadium_outlined, size: 16),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        stade!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ] else
                    const Spacer(),
                  if (diffuseur != null) ...[
                    const SizedBox(width: 10),
                    const Icon(Icons.tv, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      diffuseur!,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                  const SizedBox(width: 8),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Equipe extends StatelessWidget {
  final String nom;
  final String? logo;
  final bool alignGauche;

  const _Equipe({
    required this.nom,
    required this.logo,
    required this.alignGauche,
  });

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      _Logo(logo: logo),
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

class _Logo extends StatelessWidget {
  final String? logo;

  const _Logo({required this.logo});

  @override
  Widget build(BuildContext context) {
    if (logo == null) {
      return Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: Colors.black12,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.shield_outlined, size: 16, color: Colors.black38),
      );
    }

    return Image.asset(
      logo!,
      width: 26,
      height: 26,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: 26,
          height: 26,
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

class _Centre extends StatelessWidget {
  final String? score;

  const _Centre({required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        score ?? "vs",
        style: const TextStyle(fontWeight: FontWeight.w900),
      ),
    );
  }
}
