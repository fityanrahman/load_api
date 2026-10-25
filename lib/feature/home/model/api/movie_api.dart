import 'package:dio/dio.dart';
import 'package:load_api/core/config/app_config.dart';
import 'package:load_api/core/network/api_exception.dart';
import 'package:load_api/feature/home/model/movie_model.dart';

class MovieApi {
  final Dio _dio;

  MovieApi({Dio? dio}) : _dio = dio ?? Dio();

  Future<MovieModel> getPopularMovie({int page = 1}) async {
    final uri = Uri.https('api.themoviedb.org', '/3/movie/popular', {
      'page': page.toString(),
    });
    try {
      final response = await _dio.get(
        uri.toString(),
        options: Options(
          headers: {
            'Authorization': 'Bearer ${AppConfig.tmbdToken}',
          },
        ),
      );

      return MovieModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
