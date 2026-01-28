import 'package:flutter_mvvm_architecture/features/home/domain/home_entity.dart';

abstract class HomeRepository {
  Future<List<Post>> getPostList();
}