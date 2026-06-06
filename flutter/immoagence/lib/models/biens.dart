class Bien {
  final int id;
  final String titre;
  final String description;
  final int prix;
  final String type;
  final String statut;
  final int nombreChambre;
  final int nombreSallebain;
  final String image;

  Bien({
    required this.id,
    required this.titre,
    required this.description,
    required this.prix,
    required this.type,
    required this.statut,
    required this.nombreChambre,
    required this.nombreSallebain,
    required this.image,
  });

  factory Bien.fromJson(Map<String, dynamic> json) {
    return Bien(
      id: json['id'],
      titre: json['titre'],
      description: json['description'],
      prix: json['prix'],
      type: json['type'],
      statut: json['statut'],
      nombreChambre: json['nombre_chambre'],
      nombreSallebain: json['nombre_sallebain'],
      image: json['image'],
    );
  }
}