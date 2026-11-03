import 'package:flutter/material.dart';
import 'package:load_api/feature/detail/model/detail_model.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.movie});

  final DetailModel movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Image.network(
                'https://image.tmdb.org/t/p/w500/${movie.posterPath}',
                fit: BoxFit.cover,
              ),
            ),
            Text(movie.originalTitle!),
            Text('Popularity: ${movie.popularity!}'),
            Text('Description: ${movie.overview!}'),
          ],
        ),
      ),
    );
  }
}