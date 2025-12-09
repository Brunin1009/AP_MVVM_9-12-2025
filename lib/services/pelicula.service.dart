import 'package:ap_mvvm/models/pelicula.model.dart';

class PeliculasServies{
  Future<List<Pelicula>> fetchPeliculas() async{
    await Future.delayed(Duration(seconds: 3));
    return[
      Pelicula("La sociedad de la nieve", "J.A", "Drama", 2023),
      Pelicula("Kpop Demon Hunters", "Ian Sommerville", "Musical", 2025),
      Pelicula("Aaron el gay", "El super gay de aaron", "Homosexual", 2035)
    ];
  }
}