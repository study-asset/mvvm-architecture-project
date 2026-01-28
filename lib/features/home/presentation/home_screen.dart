import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_mvvm_architecture/features/home/providers/home_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeViewModelProvider);

    return Column(
      children: [
        state.when(
          data: (snapshot) => Expanded(
            child: ListView.builder(
              itemCount: snapshot.length,
              itemBuilder: (context, index) => Text(snapshot[index].content),
            ),
          ),
          error: (err, stack) => const Center(child: Text("Error")),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ],
    );
  }
}
