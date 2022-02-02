import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:projet_flutter/models.dart';


class ServiceMeteo {

  //champs
  static const apiKEy = "577beaea29e7576224810635975411c8";
  static const url = "";
  final String ville ;
  String options = "";


  //constructeur
  ServiceMeteo(this.ville);

  //fontions

   Future <ReponseMeteo> recupererInfos()  async {
    //variables
    final queryParams = { "q":ville , 'appid' : apiKEy , 'units' :'metric'  };
  final uri = Uri.https("api.openweathermap.org", "data/2.5/weather" , queryParams);
  final response = await http.get(uri);


  final json = jsonDecode(response.body);
  return ReponseMeteo.fromJson(json);
  }

}