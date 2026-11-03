import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:load_api/feature/detail/model/api/detail_api.dart';
import 'package:load_api/feature/detail/viewmodel/bloc/detail_bloc.dart';

class DetailProviders {
  DetailProviders._();
  
  static List<BlocProvider> providers() => [
    BlocProvider<DetailBloc>(create: (_) => DetailBloc(api: DetailApi()),)
  ];
}