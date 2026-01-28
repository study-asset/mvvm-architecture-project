import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_mvvm_architecture/features/home/presentation/home_view_model.dart';
import 'package:flutter_mvvm_architecture/features/post/domain/entity/post_entity.dart';

final homeViewModelProvider = AsyncNotifierProvider.autoDispose<HomeViewModel, List<Post>>(HomeViewModel.new);