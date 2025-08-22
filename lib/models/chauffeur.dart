class Chauffeur {
  final int id;
  final String nom;
  final String prenom;

  Chauffeur({required this.id, required this.nom, required this.prenom});

  factory Chauffeur.fromJson(Map<String, dynamic> json) => Chauffeur(
    id: json['id'],
    nom: json['nom'],
    prenom: json['prenom'],
  );
}
