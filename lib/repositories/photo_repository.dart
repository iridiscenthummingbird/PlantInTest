import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../models/photo.dart';

@injectable
class PhotoRepository {
  final _dio = Dio()..options.baseUrl = 'https://picsum.photos';

  Future<List<Photo>> getPhotos(int page, int limit) async {
    final response = await _dio.get(
      '/v2/list',
      queryParameters: {
        'page': page + 1,
        'limit': limit,
      },
    );

    final data = response.data as List;
    return data.map((json) => NetworkPhoto.fromJson(json)).toList();
  }
}
