import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/etudiant.dart';

class FirestoreService {

  final CollectionReference etudiantsCollection = 
      FirebaseFirestore.instance.collection('etudiants');

  // Récupérer tous les étudiants
  Stream<QuerySnapshot> getEtudiants() {
    return etudiantsCollection.snapshots();
  }

  // Ajouter un étudiant
  Future<void> addEtudiant(Etudiant etudiant) async {
    await etudiantsCollection.add(etudiant.toMap());
  }

  // Supprimer un étudiant
  Future<void> deleteEtudiant(String id) async {
    await etudiantsCollection.doc(id).delete();
  }

  // Mettre à jour un étudiant
  Future<void> updateEtudiant(String id, Etudiant etudiant) async {
    await etudiantsCollection.doc(id).update(etudiant.toMap());
  }

  // Récupérer un étudiant par ID
  Future<DocumentSnapshot> getEtudiantById(String id) async {
    return await etudiantsCollection.doc(id).get();
  }
}
