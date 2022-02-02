


class infoTemperature {
  final double temperature;

  infoTemperature({required this.temperature});

  factory infoTemperature.fromJson(Map<String, dynamic> json ){
    final temp = json["temp"] ;
    return infoTemperature(temperature : temp);

  }

}


// ma reponse meteo

class ReponseMeteo {

  final dynamic nomVille;
  final dynamic descMeteo;
  final dynamic main;
  final infoTemperature infoTemp;

  ReponseMeteo(this.infoTemp, {required this.nomVille, required this.descMeteo, required this.main});

  factory ReponseMeteo.fromJson(Map<String, dynamic> json ) {
    final nomVille = json['name'];
    final descMeteo =json["weather"][0];
    final main = json["main"];
    infoTemperature temp = infoTemperature.fromJson(main);
    return ReponseMeteo(temp ,nomVille: nomVille,descMeteo: descMeteo,main: main);
  }
}
