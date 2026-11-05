import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:load_api/feature/detail/view/detail_screen.dart';
import 'package:load_api/feature/detail/view/provider/detail_provider.dart';

class DetailView extends StatelessWidget {
  const DetailView({super.key, required this.movieId});

  final String movieId;

  @override
  Widget build(BuildContext context) {
    // return BlocProvider<DetailBloc>(
    //   // key: ValueKey(movieId) // useful when navigate to the same page with different movie. force to recreate the provider and screen, triggering initState again.
    //   create: (_) => DetailBloc(api: DetailApi()),
    //   child: DetailScreen(movieId: movieId),
    // );

    return MultiBlocProvider(
      key: ValueKey(movieId),
      providers: DetailProviders.providers(),
      child: DetailScreen(movieId: movieId),
    );

    // return DetailScreen(movieId: movieId);
  }
}
