class MatchOM {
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

  const MatchOM({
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
  });
}
