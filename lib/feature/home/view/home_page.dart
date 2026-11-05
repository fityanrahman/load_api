import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:load_api/core/config/app_routes.dart';
import 'package:load_api/feature/home/model/movie_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.movies});

  final List<Movie> movies;

  @override
  Widget build(BuildContext context) {
    // return ListView.builder(
    //   physics: const AlwaysScrollableScrollPhysics(),
    //   itemCount: movies.length,
    //   itemBuilder: (context, index) {
    //     final movie = movies[index];

        // return ListTile(
        //   onTap: () =>
        //       context.pushNamed(AppRoutes.detail, extra: movie.id.toString()),
        //   leading: Image.network(
        //     'https://image.tmdb.org/t/p/w500/${movie.posterPath}',
        //     width: 100,
        //     height: 100,
        //     fit: BoxFit.cover,
        //   ),
        //   title: Text(movie.title ?? ''),
        //   subtitle: Text(movie.overview ?? ''),
        // );
        return _HomePageView(
          movies: movies,
          selectedMovieId: '',
          onMovieSelected: (movieId) =>
              context.pushNamed(AppRoutes.detail, extra: movieId),
        );
    //   },
    // );
  }
}

class _HomePageView extends StatelessWidget {
  const _HomePageView({
    required this.movies,
    required this.onMovieSelected,
    this.selectedMovieId,
  });

  final List<Movie> movies;
  final String? selectedMovieId;
  final void Function(String) onMovieSelected;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];

        return ListTile(
          onTap: () => onMovieSelected(movie.id.toString()),
          leading: Image.network(
            'https://image.tmdb.org/t/p/w500/${movie.posterPath}',
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
          title: Text(movie.title ?? ''),
          subtitle: Text(movie.overview ?? ''),
        );
      },
    );
  }
}

class HomePageSidebar extends StatelessWidget {
  const HomePageSidebar({
    super.key,
    required this.movies,
    required this.selectedMovieId,
    required this.onMovieSelected,
  });

  final List<Movie> movies;
  final String? selectedMovieId;
  final void Function(String) onMovieSelected;

  @override
  Widget build(BuildContext context) {
    return _HomePageView(movies: movies, onMovieSelected: onMovieSelected);
  }
}
