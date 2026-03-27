import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class MovieService{
final String apiKey ='d57d981ec48bbe13af552d04bd0e8a8d';

Future<List<Movie>> fetchMovies() async{
  final url = Uri.parse(
    'https://api.themoviedb.org/3/movie/popular?api_key=$apiKey',);
  final response = await http.get(url);
  if(response.statusCode == 200){
    final data = jsonDecode(response.body);
    final List results= data['results'];
    return results
    .map((movieJson) => Movie.fromJson(movieJson))
    .toList();
  } else{ 
    throw Exception('failed to load movies');
  }
 
  
}
}