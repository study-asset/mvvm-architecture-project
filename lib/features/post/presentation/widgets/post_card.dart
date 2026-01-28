import 'package:flutter/material.dart';
import 'package:flutter_mvvm_architecture/features/post/domain/entity/post_entity.dart';

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 500,
      child: Column(children: [Text(post.content), Text("${post.likes}")]),
    );
  }
}
