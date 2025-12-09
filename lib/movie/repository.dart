import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:collection/collection.dart';


import 'model.dart';

class MovieRepository {
  static final repository = MovieRepository();

  final baseURL = 'https://ghibliapi.vercel.app/films';

  MovieRepository();

  Movie? fetch(String id) {
    return _movies.firstWhereOrNull((movie) => movie.id == id);
  }

Future<List<Movie>> fetchAll() async {
  final response = await http.get(Uri.parse(baseURL));

  if (response.statusCode != 200) {
    throw Exception('Failed to load movies: ${response.statusCode}');
  }

  final decoded = jsonDecode(response.body);

  // The API returns a JSON array at the top level
  final List<dynamic> jsonList = decoded as List<dynamic>;

  _movies.clear();

  for (final item in jsonList) {
    final jsonMovie = item as Map<String, dynamic>;

    final movie = Movie(
      id: jsonMovie['id'] as String,
      title: jsonMovie['title'] as String,
      url: jsonMovie['image'] as String? ?? '',
    );

    _movies.add(movie);
  }

  return _movies;
}
}