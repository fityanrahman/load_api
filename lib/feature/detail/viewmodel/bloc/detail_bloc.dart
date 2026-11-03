import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:load_api/core/network/api_exception.dart';
import 'package:load_api/feature/detail/model/api/detail_api.dart';
import 'package:load_api/feature/detail/model/detail_model.dart';

part 'detail_event.dart';
part 'detail_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  DetailBloc({required this.api}) : super(DetailState()) {
    on<FetchDetail>(_onLoadMovieDetail);
  }

  final DetailApi api;

  Future<void> _onLoadMovieDetail(
    FetchDetail event,
    Emitter<DetailState> emit,
  ) async {
    emit(state.copyWith(status: DetailStatus.loading));
    try {
      final result = await api.getDetailMovie(movieId: event.movieId);

      emit(state.copyWith(status: DetailStatus.success, detail: result));
    } on ApiException catch (e) {
      emit(
        state.copyWith(status: DetailStatus.failure, errorMessage: e.message),
      );
    } catch (e, st) {
      log('unable to fetch detail', error: e, stackTrace: st);

      emit(
        state.copyWith(
          status: DetailStatus.failure,
          errorMessage: 'Unable to fetch detail. Please try again.',
        ),
      );
    }
  }
}
