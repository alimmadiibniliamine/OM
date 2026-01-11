import 'package:flutter/material.dart';

class CarteProchainMatch extends StatelessWidget {
  final String competition;
  final String dateHeure;
  final String equipeDomicile;
  final String equipeExterieure;
  final String diffuseur;

  const CarteProchainMatch({
    super.key,
    required this.competition,
    required this.dateHeure,
    required this.equipeDomicile,
    required this.equipeExterieure,
    required this.diffuseur,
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
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  competition,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                dateHeure,
                style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w700),
              )
            ],
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              _BlocEquipe(nom: equipeDomicile),
              const SizedBox(width: 10),
              const Text("vs", style: TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(width: 10),
              _BlocEquipe(nom: equipeExterieure),
            ],
          ),

          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.tv, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Diffuseur : $diffuseur",
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ],
      ),
    );
  }
}

class _BlocEquipe extends StatelessWidget {
  final String nom;

  const _BlocEquipe({required this.nom});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.04),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            const Icon(Icons.shield_outlined, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                nom,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
