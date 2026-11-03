part of 'detail_bloc.dart';

abstract class DetailEvent {}

class FetchDetail extends DetailEvent {
  final String movieId;

  FetchDetail({required this.movieId});
}
