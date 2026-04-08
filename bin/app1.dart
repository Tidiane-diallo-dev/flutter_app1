

import 'package:app1/models/Etudiant.dart';
import 'package:app1/models/enseignant.dart';
import 'package:app1/services/api_services.dart';

Future<void> main() async {
  print("Hello Word !");

  Etudiant e = Etudiant(matricule: 300,
   prenom: "Ibrahima",
    note: 18.5,
     nom: "Gueye"
    );

  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);

  print("-" * 100);

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  const annee = 2026;
  print("l'annee est : $annee");

  print("-" * 100);

  e.moyenne = 18.4;
  print(e.moyenne);

  print(e.toString());

  print("-" * 100);
  print(e);

  Map<String, dynamic> etudiant = {
    "prenom":"Amadou Tidiane",
    "nom": "Diallo",
    "matricule": 56000,
    "moyenne": 18,
    "note": 18.75
    };

    print("-" * 100);
    print("Affichage du map");

    print(etudiant["prenom"]);
    print(etudiant["nom"]);
    print(etudiant["matricule"]);
    print(etudiant["moyenne"]);
    print(etudiant["note"]);

    Etudiant e2 = Etudiant(
      matricule: etudiant["matricule"],
      prenom: etudiant["prenom"],
      note: etudiant["note"],
      nom: etudiant["nom"],
    );

    print("|"* 100);
    print("La methode FROM Map");

    Etudiant e3 = Etudiant.fromMap(etudiant);
    e3.moyenne = 19.75;
    print(e3.toString());

    List<Map<String, dynamic>>etudiants =[
      {
         "prenom":"Amadou Tidiane",
    "nom": "Diallo",
    "matricule": 56000,
    "moyenne": 18,
    "note": 18.75
      },
      {
         "prenom":"Mamadou Alpha",
    "nom": "Bah",
    "matricule": 2000,
    "moyenne": 17,
    "note": 19.75
      },
    ];

    print("|" * 100);
    print("Utilisation de ForEach");
    etudiants.forEach((e){
    /*  Etudiant et = Etudiant .fromMap(e);
      print(et.toString());  */

     print(Etudiant.fromMap(e).toString());
    });

    print("|" * 100);

    print("Utilisation de for in");

    var resultat;
    for(var e in etudiants){
      print(Etudiant.fromMap(e).toString());
    }

    final result = await ApiServices.getDate("https://jsonplaceholder.typicode.com/users");
  List<Map<String, dynamic>> value = List<Map<String,  dynamic>>.from(result);

  print("|-" * 100);
  for( var e in value){
    print("${e["name"]} ${e["username"]} ${e["email"]}");
  }

  Enseignant en = Enseignant(
    matiere: "IA",
     prenom: "Amadou",
     nom: "Diallow",
      matricule: '3900'
  );

  print("|-" * 100);
  print("${en.matricule} ${en.nom} ${en.prenom} ${en.matiere}");
}
