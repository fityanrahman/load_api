part of 'detail_bloc.dart';

enum DetailStatus { initial, loading, success, failure }

class DetailState extends Equatable {
  const DetailState({
    this.status = DetailStatus.initial,
    this.detail,
    this.errorMessage = '',
  });

  final DetailStatus status;
  final DetailModel? detail;
  final String errorMessage;

  DetailState copyWith({
    DetailStatus? status,
    DetailModel? detail,
    String? errorMessage,
  }) {
    return DetailState(
      status: status ?? this.status,
      detail: detail ?? this.detail,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, detail, errorMessage];
}
