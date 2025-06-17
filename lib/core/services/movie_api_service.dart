import 'dart:convert';
import 'package:flixora/core/constants/api_keys.dart';
import 'package:flixora/features/movies/data/model/movie_model.dart' show MovieModel;
import 'package:http/http.dart' as http;

class MovieApiService {
  static const String apiKey = ApiKeys.tmdbApiKey;
  static const String baseUrl = 'https://api.themoviedb.org/3';

  Future<List<MovieModel>> fetchPopularMovies() async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/popular?api_key=$apiKey&language=en-US&page=1'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['results'] as List)
          .map((movie) => MovieModel.fromJson(movie))
          .toList();
    } else {
      throw Exception('Failed to load popular movies: ${response.statusCode}');
    }
  }

  Future<List<MovieModel>> fetchNowShowingMovies() async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/now_playing?api_key=$apiKey&language=en-US&page=1'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['results'] as List)
          .map((movie) => MovieModel.fromJson(movie))
          .toList();
    } else {
      throw Exception('Failed to load now showing movies: ${response.statusCode}');
    }
  }
}
