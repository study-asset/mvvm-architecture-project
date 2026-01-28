import 'package:flutter_mvvm_architecture/features/home/data/home_api.dart';
import 'package:flutter_mvvm_architecture/features/home/data/home_dto.dart';
import 'package:flutter_mvvm_architecture/features/home/domain/home_entity.dart';
import 'package:flutter_mvvm_architecture/features/home/domain/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeApi api;

  HomeRepositoryImpl(this.api);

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