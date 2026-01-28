import 'package:flutter/material.dart';
import 'package:flutter_mvvm_architecture/features/post/domain/entity/post_entity.dart';
import 'package:flutter_mvvm_architecture/features/post/presentation/widgets/post_card.dart';

class PostList extends StatelessWidget {
  final List<Post> items;

  const PostList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      itemBuilder: (context, index) {
        return PostCard(key: ValueKey(items[index].postId), post: items[index]);
      },
    );
  }
}
