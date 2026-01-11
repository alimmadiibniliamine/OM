import 'package:flutter/material.dart';

class CommutateurMatches extends StatelessWidget {
  final bool afficherAVenir;
  final VoidCallback surAVenir;
  final VoidCallback surResultats;

  const CommutateurMatches({
    super.key,
    required this.afficherAVenir,
    required this.surAVenir,
    required this.surResultats,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.06),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: _BoutonSegment(
              titre: "À venir",
              actif: afficherAVenir,
              onTap: surAVenir,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _BoutonSegment(
              titre: "Résultats",
              actif: !afficherAVenir,
              onTap: surResultats,
            ),
          ),
        ],
      ),
    );
  }
}

class _BoutonSegment extends StatelessWidget {
  final String titre;
  final bool actif;
  final VoidCallback onTap;

  const _BoutonSegment({
    required this.titre,
    required this.actif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: actif ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          titre,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: actif ? Colors.black : Colors.black54,
          ),
        ),
      ),
    );
  }
}
