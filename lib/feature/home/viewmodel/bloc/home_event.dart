part of 'home_bloc.dart';

abstract class HomeEvent {}

class FetchMovie extends HomeEvent {
  final int page;
  FetchMovie({this.page = 1});
}

