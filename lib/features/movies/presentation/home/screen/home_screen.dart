import 'package:flixora/core/services/movie_api_service.dart';
import 'package:flixora/core/theme/app_colors.dart';
import 'package:flixora/features/movies/data/model/movie_model.dart';
import 'package:flixora/features/movies/presentation/home/widget/custom_app_bar.dart';
import 'package:flixora/features/movies/presentation/home/widget/custom_header.dart';
import 'package:flixora/features/movies/presentation/home/widget/custom_movie_detail_card.dart';
import 'package:flixora/features/movies/presentation/home/widget/custom_movie_poster_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<MovieModel>> futureNowShowing;
  late Future<List<MovieModel>> futurePopular;
  final MovieApiService apiService = MovieApiService();

  @override
  void initState() {
    super.initState();
    futureNowShowing = apiService.fetchNowShowingMovies();
    futurePopular = apiService.fetchPopularMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.formBackgroundColor,
      appBar: CustomAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            children: [
              CustomHeader(title: "Now Showing"),
              const SizedBox(height: 15.0),

              SizedBox(
                height: 240.h,
                child: FutureBuilder<List<MovieModel>>(
                  future: futureNowShowing,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      final movies = snapshot.data!;
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: movies.length,
                        itemBuilder: (context, index) {
                          final movie = movies[index];
                          return Padding(
                            padding: const EdgeInsets.only(
                              right: 8.0,
                              bottom: 4.0,
                              top: 4.0,
                            ),
                            child: CustomMoviePosterCard(
                              movieName: movie.title,
                              rating: movie.voteAverage,
                              onTap: () {},
                              imageUrl: movie.fullPosterUrl,
                            ),
                          );
                        },
                      );
                    } else if (snapshot.hasError) {
                      return Center(child: Text('${snapshot.error}'));
                    }
                    return Center(child: CircularProgressIndicator());
                  },
                ),
              ),

              const SizedBox(height: 15.0),
              CustomHeader(title: "Popular"),

              FutureBuilder<List<List<MovieModel>>>(
                future: Future.wait<List<MovieModel>>([
                  futurePopular,
                  futureNowShowing,
                ]),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    final popularMovies = snapshot.data![0];
                    final nowShowingMovies = snapshot.data![1];

                    final filteredPopular =
                        popularMovies
                            .where(
                              (popMovie) =>
                                  !nowShowingMovies.any(
                                    (nowMovie) => nowMovie.id == popMovie.id,
                                  ),
                            )
                            .toList();

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: filteredPopular.length,
                      itemBuilder: (context, index) {
                        final movie = filteredPopular[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: CustomMovieDetailCard(
                            imageUrl: movie.fullPosterUrl,
                            movieName: movie.title,
                            rating: movie.voteAverage,
                            genreNames: movie.genreNames,
                            releaseDate: movie.releaseDate,
                          ),
                        );
                      },
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Text('خطأ: ${snapshot.error}'));
                  }
                  return Center(child: CircularProgressIndicator());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
