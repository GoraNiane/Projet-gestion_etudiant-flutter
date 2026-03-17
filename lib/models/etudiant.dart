class Etudiant {

  String id;
  String nom;
  String prenom;
  String classe;

  Etudiant({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.classe,
  });

  Map<String, dynamic> toMap() {

    return {
      'nom': nom,
      'prenom': prenom,
      'classe': classe,
    };
  }

}