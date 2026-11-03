import 'package:dio/dio.dart';
import 'package:load_api/core/config/app_config.dart';
import 'package:load_api/core/network/api_exception.dart';
import 'package:load_api/feature/detail/model/detail_model.dart';

class DetailApi {
  final Dio _dio;

  DetailApi({Dio? dio}) : _dio = dio ?? Dio();

  Future<DetailModel> getDetailMovie({String? movieId}) async {
    final uri = Uri.https('api.themoviedb.org', '/3/movie/$movieId');

    try {
      final response = await _dio.get(
        uri.toString(),
        options: Options(
          headers: {'Authorization': 'Bearer ${AppConfig.tmbdToken}'},
        ),
      );

      return DetailModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
