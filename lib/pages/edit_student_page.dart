import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/firestore_service.dart';

class EditStudentPage extends StatefulWidget {

  final String id;
  final String nom;
  final String prenom;
  final String classe;

  EditStudentPage({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.classe,
  });

  @override
  _EditStudentPageState createState() => _EditStudentPageState();
}

class _EditStudentPageState extends State<EditStudentPage> {

  final _formKey = GlobalKey<FormState>();

  late String nom;
  late String prenom;
  late String classe;

  FirestoreService service = FirestoreService();

  @override
  void initState() {
    super.initState();
    nom = widget.nom;
    prenom = widget.prenom;
    classe = widget.classe;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Modifier étudiant"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                initialValue: nom,
                decoration: InputDecoration(labelText: "Nom"),
                validator: (value) =>
                    value!.isEmpty ? "Champ obligatoire" : null,
                onSaved: (value) => nom = value!,
              ),

              TextFormField(
                initialValue: prenom,
                decoration: InputDecoration(labelText: "Prénom"),
                validator: (value) =>
                    value!.isEmpty ? "Champ obligatoire" : null,
                onSaved: (value) => prenom = value!,
              ),

              TextFormField(
                initialValue: classe,
                decoration: InputDecoration(labelText: "Classe"),
                validator: (value) =>
                    value!.isEmpty ? "Champ obligatoire" : null,
                onSaved: (value) => classe = value!,
              ),

              SizedBox(height: 20),

              ElevatedButton(
                child: Text("Modifier"),
                onPressed: () {

                  if (_formKey.currentState!.validate()) {

                    _formKey.currentState!.save();

                    Etudiant etudiant = Etudiant(
                        id: widget.id,
                        nom: nom,
                        prenom: prenom,
                        classe: classe);

                    service.updateEtudiant(widget.id, etudiant);

                    Navigator.pop(context);
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
