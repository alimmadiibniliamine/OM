import 'package:flutter/material.dart';

class LigneTitreSection extends StatelessWidget {
  final String titre;
  final VoidCallback? surVoirTout;

  const LigneTitreSection({
    super.key,
    required this.titre,
    this.surVoirTout,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            titre,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
        TextButton(
          onPressed: surVoirTout,
          child: const Text("Voir tout"),
        ),
      ],
    );
  }
}
