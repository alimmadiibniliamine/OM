class ActualiteOM {
  final String id;
  final String categorie;
  final String titre;
  final String date;
  final String image;   // chemin asset: assets/images/...
  final String contenu; // texte de démo

  const ActualiteOM({
    required this.id,
    required this.categorie,
    required this.titre,
    required this.date,
    required this.image,
    required this.contenu,
  });
}
