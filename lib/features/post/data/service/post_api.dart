import 'dart:convert';

import 'package:flutter_mvvm_architecture/core/network/dio_instance.dart';

class PostAPI {
  final DioInstance _dio;

  const PostAPI(this._dio);

  Future<List<Map<String, dynamic>>> getPostList() async {
    final response = await _dio.get("/post/list");

    if(response.statusCode != 200) {
      throw Exception('GET /post/list failed');
    }

    return jsonDecode(response.data) as List<Map<String, dynamic>>;
  }
}