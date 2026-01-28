import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_mvvm_architecture/features/post/providers/post_providers.dart';
import 'package:flutter_mvvm_architecture/features/post/domain/entity/post_entity.dart';

class HomeViewModel extends AsyncNotifier<List<Post>> {
  @override
  Future<List<Post>> build() async {
    return ref.watch(postRepositoryProvider).getPostList();
  }

  Future<void> refetch() async {
    state = AsyncValue.loading();
    state = await AsyncValue.guard(() => ref.watch(postRepositoryProvider).getPostList());
  }
}