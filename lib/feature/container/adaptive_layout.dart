import 'package:flutter/material.dart';
import 'package:load_api/feature/detail/view/detail_view.dart';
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
    setState(() {
      selectedMovieId = movieId;
    });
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
            Expanded(
              child: selectedMovieId.isEmpty
                  ? const Center(child: Text('Select a movie'))
                  : DetailView(movieId: selectedMovieId),
            ),
          ],
        ),
      ),
    );
  }
}
