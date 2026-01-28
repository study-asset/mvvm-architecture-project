import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_mvvm_architecture/core/network/dio_instance.dart';
import 'package:flutter_mvvm_architecture/features/home/data/home_api.dart';
import 'package:flutter_mvvm_architecture/features/home/data/home_repository_impl.dart';
import 'package:flutter_mvvm_architecture/features/home/domain/home_repository.dart';
import 'package:flutter_mvvm_architecture/features/home/domain/home_entity.dart';
import 'package:flutter_mvvm_architecture/features/home/presentation/home_view_model.dart';

final homeClientProvider = Provider<HomeApi>((ref) {
  final DioInstance dio = ref.watch(dioProvider);
  return HomeApi(dio);
});

final homeRepositoryProvider = Provider.autoDispose<HomeRepository>((ref) {
  return HomeRepositoryImpl(ref.watch(homeClientProvider));
});

final homeViewModelProvider = AsyncNotifierProvider.autoDispose<HomeViewModel, List<Post>>(HomeViewModel.new);