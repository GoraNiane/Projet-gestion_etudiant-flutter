import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/etudiant.dart';

class FirestoreService {

  final CollectionReference etudiants =
      FirebaseFirestore.instance.collection('etudiants');

  // Ajouter étudiant
  Future addEtudiant(Etudiant etudiant) async {

    return await etudiants.add(etudiant.toMap());
  }

  // Lire étudiants
  Stream<QuerySnapshot> getEtudiants() {

    return etudiants.snapshots();
  }

  // Supprimer étudiant
  Future deleteEtudiant(String id) async {

    return await etudiants.doc(id).delete();
  }

  // Modifier étudiant
  Future updateEtudiant(String id, Etudiant etudiant) async {

    return await etudiants.doc(id).update(etudiant.toMap());
  }
}