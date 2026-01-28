import 'package:flutter/material.dart';
import 'package:flutter_mvvm_architecture/features/post/domain/entity/post_entity.dart';

class PostList extends StatelessWidget {
  final List<Post> items;

  const PostList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) => Text(items[index].content),
    );
  }
}
