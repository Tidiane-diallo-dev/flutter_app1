// ignore: file_names
class Etudiant {

  //late String prenom;
  //late String nom;
  //late String matriculs;
  //late double _moyenne;

  //final String prenom;
  //final String nom;
  //final int matriculs;
  //double  _moyenne = 0;

  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0;
  double note;

  //Construie un constructeur avec argument
  //Etudiant (this.prenom, this.nom, this.matriculs, this._moyenne);

  //Constructeur argument nomme
  Etudiant({required this.prenom,
          required this.nom,
          required this.matricule,
          required this.note
          });

  double get moyenne => _moyenne;
  
  
  set moyenne(double x) {
    if(x >= 0 && x <= 20){
      _moyenne = x;
    } else{
      print("La moyenne doit etre entre 0 et 20");
    }
  }
  @override
  String toString() {
    // TODO: implement toString
   
      return "Matricule : $matricule $prenom $nom a $_moyenne de moyenne";
    } 

    static Etudiant fromMap(Map<String, dynamic> et){
      return Etudiant(
        prenom: et["prenom"],
         nom: et ["nom"],
          matricule: et['matricule'], note: et["note"]
          );
    }
  }
