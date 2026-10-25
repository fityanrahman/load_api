part of 'home_bloc.dart';

enum Status {
  initial,
  loading,
  success,
  failure,
  empty,
  loadingMore,
  errorMore,
}

class HomeState extends Equatable {
  const HomeState({
    this.status = Status.initial,
    this.movies = const [],
    this.currentPage = 0,
    this.totalPage = 0,
    this.errorMessage = '',
  });

  final Status status;
  final List<Movie> movies;
  final int currentPage;
  final int totalPage;
  final String errorMessage;

  HomeState copyWith ({
    Status? status,
    List<Movie>? movies,
    int? currentPage,
    int? totalPage,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      movies: movies ?? this.movies,
      currentPage: currentPage ?? this.currentPage,
      totalPage: totalPage ?? this.totalPage,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [status, movies, currentPage, totalPage, errorMessage];
}
