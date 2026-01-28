import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_mvvm_architecture/core/network/dio_instance.dart';
import 'package:flutter_mvvm_architecture/features/post/data/service/post_api.dart';
import 'package:flutter_mvvm_architecture/features/post/data/repository/post_repository_impl.dart';
import 'package:flutter_mvvm_architecture/features/post/domain/repository/post_repository.dart';

final postClientProvider = Provider<PostAPI>((ref) {
  final DioInstance dio = ref.watch(dioProvider);
  return PostAPI(dio);
});

final postRepositoryProvider = Provider.autoDispose<PostRepository>((ref) {
  return PostRepositoryImpl(ref.watch(postClientProvider));
});