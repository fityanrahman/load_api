import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Image.network(
              'https://image.tmdb.org/t/p/w500/r08LxMJCbf1SiJIWeyH9aJmdqwC.jpg',
              fit: BoxFit.cover,
            ),
          ),
          Text('Movie Title'),
          Text('Rating'),
          Text('Description'),
        ],
      ),
    );
  }
}