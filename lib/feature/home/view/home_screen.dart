import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:load_api/feature/container/adaptive_layout.dart';
import 'package:load_api/feature/home/viewmodel/bloc/home_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(FetchMovie());
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            final status = state.status;

            switch (status) {
              case Status.loading:
                return const Center(child: CircularProgressIndicator());
              case Status.failure:
                return RefreshIndicator(
                  onRefresh: () async => bloc.add(FetchMovie()),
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
              case Status.success:
                return RefreshIndicator(
                  onRefresh: () async => bloc.add(FetchMovie()),
                  child: AdaptiveLayout(movies: state.movies),
                );
              default:
                return Center(child: Text('Initializing'));
            }
          },
        ),
      ),
    );
  }
}
