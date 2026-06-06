class LocationModel {
  final int id;
  final String nom;
  final String prenom;
  final String telephone;
  final int userId;
  final int bienId;

  LocationModel({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.userId,
    required this.bienId,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      telephone: json['telephone'],
      userId: json['user_id'],
      bienId: json['bien_id'],
    );
  }
}