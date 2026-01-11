import 'package:flutter/material.dart';

class TitreGroupe extends StatelessWidget {
  final String texte;

  const TitreGroupe({
    super.key,
    required this.texte,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 10),
      child: Text(
        texte,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w900,
          color: Colors.black54,
        ),
      ),
    );
  }
}
