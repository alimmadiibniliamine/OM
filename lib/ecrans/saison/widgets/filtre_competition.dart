import 'package:flutter/material.dart';

class FiltreCompetition extends StatelessWidget {
  final List<String> competitions;
  final String selection;
  final ValueChanged<String> surChangement;

  const FiltreCompetition({
    super.key,
    required this.competitions,
    required this.selection,
    required this.surChangement,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: competitions.map((c) {
          final actif = c == selection;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(c),
              selected: actif,
              onSelected: (_) => surChangement(c),
            ),
          );
        }).toList(),
      ),
    );
  }
}
