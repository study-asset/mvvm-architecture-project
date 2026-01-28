import 'package:flutter_mvvm_architecture/features/post/domain/entity/post_entity.dart';

abstract class PostRepository {
  Future<List<Post>> getPostList();
}