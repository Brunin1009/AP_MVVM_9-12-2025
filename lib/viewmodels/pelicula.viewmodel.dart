import 'package:ap_mvvm/models/pelicula.model.dart';
import 'package:ap_mvvm/services/pelicula.service.dart';
import 'package:flutter/cupertino.dart';

class PeliculaViewModel  extends ChangeNotifier{
  final PeliculasServies _peliculasService = PeliculasServies();
  List<Pelicula> _peliculas = [];
  bool _cargando = false;
  List<Pelicula> get peliculas => _peliculas;
  bool get cargando => _cargando;

  Future<void> fecthPeliculas() async{

    _cargando = true;
    notifyListeners();
    _peliculas=await _peliculasService.fetchPeliculas();
    _cargando=false;
    notifyListeners();
  }

}