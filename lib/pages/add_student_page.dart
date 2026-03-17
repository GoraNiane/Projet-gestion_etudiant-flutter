import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/firestore_service.dart';

class AddStudentPage extends StatefulWidget {

  @override
  _AddStudentPageState createState() => _AddStudentPageState();
}

class _AddStudentPageState extends State<AddStudentPage> {

  final _formKey = GlobalKey<FormState>();

  String nom = "";
  String prenom = "";
  String classe = "";

  FirestoreService service = FirestoreService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Ajouter étudiant"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                decoration: InputDecoration(labelText: "Nom"),
                validator: (value) =>
                    value!.isEmpty ? "Champ obligatoire" : null,
                onSaved: (value) => nom = value!,
              ),

              TextFormField(
                decoration: InputDecoration(labelText: "Prénom"),
                validator: (value) =>
                    value!.isEmpty ? "Champ obligatoire" : null,
                onSaved: (value) => prenom = value!,
              ),

              TextFormField(
                decoration: InputDecoration(labelText: "Classe"),
                validator: (value) =>
                    value!.isEmpty ? "Champ obligatoire" : null,
                onSaved: (value) => classe = value!,
              ),

              SizedBox(height: 20),

              ElevatedButton(
                child: Text("Ajouter"),
                onPressed: () {

                  if (_formKey.currentState!.validate()) {

                    _formKey.currentState!.save();

                    Etudiant etudiant = Etudiant(
                        id: "",
                        nom: nom,
                        prenom: prenom,
                        classe: classe);

                    service.addEtudiant(etudiant);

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