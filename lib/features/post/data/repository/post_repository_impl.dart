import 'package:flutter_mvvm_architecture/features/post/data/dto/post_dto.dart';
import 'package:flutter_mvvm_architecture/features/post/data/service/post_api.dart';
import 'package:flutter_mvvm_architecture/features/post/domain/entity/post_entity.dart';
import 'package:flutter_mvvm_architecture/features/post/domain/repository/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostAPI api;

  const PostRepositoryImpl(this.api);

  List<Post> _toEntry(List<PostDTO> dto) => dto.map((data) => Post(
    postId: data.postId,
    content: data.content,
    likes: data.likes
  )).toList();

  @override
  Future<List<Post>> getPostList() async {
    final json = await api.getPostList();
    final dto = json.map((data) => PostDTO.fromJson(data)).toList();
    return _toEntry(dto);
  }
}