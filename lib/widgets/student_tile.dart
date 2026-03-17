import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../pages/edit_student_page.dart';

class StudentTile extends StatelessWidget {

  final String id;
  final String nom;
  final String prenom;
  final String classe;

  StudentTile({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.classe,
  });

  FirestoreService service = FirestoreService();

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: EdgeInsets.all(10),

      child: ListTile(

        title: Text("$nom $prenom"),
        subtitle: Text(classe),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.edit, color: Colors.blue),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditStudentPage(
                      id: id,
                      nom: nom,
                      prenom: prenom,
                      classe: classe,
                    ),
                  ),
                );
              },
            ),
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {

                showDialog(
                    context: context,
                    builder: (_) {

                      return AlertDialog(
                        title: Text("Supprimer"),
                        content:
                            Text("Voulez-vous supprimer cet étudiant ?"),
                        actions: [

                          TextButton(
                            child: Text("Non"),
                            onPressed: () {

                              Navigator.pop(context);
                            },
                          ),

                          TextButton(
                            child: Text("Oui"),
                            onPressed: () {

                              service.deleteEtudiant(id);
                              Navigator.pop(context);
                            },
                          )
                        ],
                      );
                    });
              },
            ),
          ],
        ),
      ),
    );
  }
}
