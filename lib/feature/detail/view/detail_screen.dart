import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:load_api/feature/detail/view/detail_page.dart';
import 'package:load_api/feature/detail/viewmodel/bloc/detail_bloc.dart';

class DetailScreen extends StatefulWidget {
  final String movieId;

  const DetailScreen({super.key, required this.movieId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DetailBloc>().add(FetchDetail(movieId: widget.movieId));
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DetailBloc>();

    return Scaffold(
      body: SafeArea(
        top: false,
        child: BlocBuilder<DetailBloc, DetailState>(
          builder: (context, state) {
            final status = state.status;

            switch (status) {
              case DetailStatus.loading:
                return const Center(child: CircularProgressIndicator());
              case DetailStatus.failure:
                return RefreshIndicator(
                  onRefresh: () async =>
                      bloc.add(FetchDetail(movieId: widget.movieId)),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(child: Text(state.errorMessage)),
                      ),
                    ],
                  ),
                );
              case DetailStatus.success:
                return RefreshIndicator(
                  onRefresh: () async =>
                      bloc.add(FetchDetail(movieId: widget.movieId)),
                  child: DetailPage(movie: state.detail!),
                );
              default:
                return const Center(child: Text('Initializating'));
            }
          },
        ),
      ),
    );
  }
}
