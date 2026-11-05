import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:load_api/feature/detail/view/detail_screen.dart';
import 'package:load_api/feature/detail/viewmodel/bloc/detail_bloc.dart';
import 'package:load_api/feature/home/model/movie_model.dart';
import 'package:load_api/feature/home/view/home_page.dart';

const largeScreenMinWidth = 600;

class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key, required this.movies});

  final List<Movie> movies;

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  String selectedMovieId = '';
  void onMovieSelected(String movieId) {
    context.read<DetailBloc>().add(FetchDetail(movieId: movieId));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        final isLargeScreen = constraint.maxWidth > largeScreenMinWidth;
        if (isLargeScreen) {
          return _buildLargeLayout();
        } else {
          return HomePage(movies: widget.movies);
        }
      },
    );
  }

  Widget _buildLargeLayout() {
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            SizedBox(
              width: 320,
              child: HomePageSidebar(
                movies: widget.movies,
                selectedMovieId: selectedMovieId,
                onMovieSelected: onMovieSelected,
              ),
            ),
            const VerticalDivider(),
            Expanded(child: DetailScreen(movieId: selectedMovieId)),
          ],
        ),
      ),
    );
  }
}
