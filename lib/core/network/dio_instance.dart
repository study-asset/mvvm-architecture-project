import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DioInstance {
  static final DioInstance _instance = DioInstance._internal();
  factory DioInstance() => _instance;

  late final Dio _dio;
  Dio get dio => _dio;

  DioInstance._internal() {
    final BaseOptions options = BaseOptions(
      baseUrl: "http://10.0.2.2:8080",
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    );

    _dio = Dio(options);
    _addInterceptor();
  }

  void _addInterceptor() {
    _dio.interceptors.add(LogInterceptor());
  }

  Future<Response<T>> get<T>(String url) async {
    return _dio.get(url);
  }
}

final dioProvider = Provider<DioInstance>((ref) => DioInstance());
