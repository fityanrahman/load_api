import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:load_api/core/network/api_exception.dart';
import 'package:load_api/feature/home/model/api/movie_api.dart';
import 'package:load_api/feature/home/model/movie_model.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MovieApi api;

  HomeBloc({required this.api}) : super(HomeState()) {
    on<FetchMovie>(_onFetchMovie);
  }

  Future<void> _onFetchMovie(FetchMovie event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: Status.loading, errorMessage: ''));

    try {
      final result = await api.getPopularMovie();

      emit(
        state.copyWith(
          status: Status.success,
          movies: result.results,
          currentPage: result.page,
          totalPage: result.totalPages,
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(status: Status.failure, errorMessage: e.message));
    } catch (e, st) {
      log('unable to fetch movies', error: e, stackTrace: st);
      emit(
        state.copyWith(
          status: Status.failure,
          errorMessage: 'Unable to load movies. Please try again.',
        ),
      );
    }
  }
}
