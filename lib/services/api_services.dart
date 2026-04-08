import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiServices {
  static dynamic getDate(String url) async{

    try {
      //var apichaine = "https://jsonplaceholder.typicode.com/users";
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200){
        // Json de code
       var value = jsonDecode(response.body);
       return value;
      } else {
        throw ("code : ${response.statusCode} Raison : ${response.reasonPhrase}");
      }

    } catch (e, stackTrace) {
      print("$e $stackTrace");
    }

  }
}