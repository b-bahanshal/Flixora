import 'package:flixora/core/constants/api_keys.dart';
import 'package:flixora/features/movies/data/model/movie_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:logger/logger.dart';

class MovieRemoteDataSource {
  static const String _baseUrl = 'https://api.themoviedb.org/3/movie';
  final Logger _logger = Logger();

  Future<List<MovieModel>> fetchPopularMovies() async {
    try {
      _logger.i('Requesting popular movies from TMDB API...');
      
      final response = await http.get(
        Uri.parse('$_baseUrl/popular?api_key=${ApiKeys.tmdb}'),
      );

      _logger.d('API Status: ${response.statusCode}'); // فقط كود الحالة

      if (response.statusCode == 200) {
        final data = json.decode(response.body)['results'] as List;
        _logger.i('Fetched ${data.length} movies successfully');
        
        return data.map((movie) => MovieModel.fromJson(movie)).toList();
      } else {
        throw Exception('API Request Failed - Status: ${response.statusCode}');
      }
    } catch (e) {
      _logger.e('API Request Error: ${e.toString()}');
      rethrow;
    }
  }
}