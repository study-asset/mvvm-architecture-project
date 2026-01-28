import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_mvvm_architecture/features/home/providers/home_providers.dart';
import 'package:flutter_mvvm_architecture/features/post/presentation/widgets/post_list.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeViewModelProvider);

    return Column(
      children: [
        Expanded(
          child: state.when(
            data: (items) => PostList(items: items),
            error: (err, stack) => const Center(child: Text("Error")),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
        ),
      ],
    );
  }
}
