import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:load_api/feature/home/model/api/movie_api.dart';
import 'package:load_api/feature/home/viewmodel/bloc/home_bloc.dart';

class AppProvider {
  AppProvider._();

  static List<BlocProvider> providers() => [
    BlocProvider<HomeBloc>(create: (_) => HomeBloc(api: MovieApi())),
  ];
}
