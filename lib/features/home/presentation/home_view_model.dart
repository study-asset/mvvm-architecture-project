import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_mvvm_architecture/features/home/domain/home_entity.dart';
import 'package:flutter_mvvm_architecture/features/home/providers/home_providers.dart';

class HomeViewModel extends AsyncNotifier<List<Post>> {
  @override
  Future<List<Post>> build() async {
    return ref.watch(homeRepositoryProvider).getPostList();
  }

  Future<void> refetch() async {
    state = AsyncValue.loading();
    state = await AsyncValue.guard(() => ref.watch(homeRepositoryProvider).getPostList());
  }
}