import 'package:flutter/material.dart';
import 'package:load_api/feature/detail/view/detail_page.dart';

class DetailScreen extends StatefulWidget {
  final String movieId;

  const DetailScreen({super.key, required this.movieId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(top: false, child: DetailPage()));
  }
}
