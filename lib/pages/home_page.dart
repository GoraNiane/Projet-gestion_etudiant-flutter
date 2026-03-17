import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firestore_service.dart';
import '../widgets/student_tile.dart';
import 'add_student_page.dart';

class HomePage extends StatefulWidget {

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  FirestoreService service = FirestoreService();

  String search = "";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Liste des étudiants"),
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {

          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AddStudentPage()));
        },
      ),

      body: Column(
        children: [

          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Rechercher étudiant...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {

                setState(() {
                  search = value.toLowerCase();
                });
              },
            ),
          ),

          Expanded(
            child: StreamBuilder(
              stream: service.getEtudiants(),
              builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {

                if (!snapshot.hasData) {

                  return Center(child: CircularProgressIndicator());
                }

                var students = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {

                    var data = students[index];

                    if (search.isNotEmpty &&
                        !data['nom']
                            .toString()
                            .toLowerCase()
                            .contains(search)) {

                      return Container();
                    }

                    return StudentTile(
                      id: data.id,
                      nom: data['nom'],
                      prenom: data['prenom'],
                      classe: data['classe'],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}