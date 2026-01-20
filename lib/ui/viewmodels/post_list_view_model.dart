import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:local_crud/business/models/post.dart';
import 'package:local_crud/data/repositories/post_repository.dart';

class PostListViewModel extends ChangeNotifier {
  final PostRepository _postRepository = GetIt.I<PostRepository>();

  PostListViewModel() {
    _postRepository.addListener(notifyListeners);
  }

  @override
  void dispose() {
    _postRepository.removeListener(notifyListeners);
    super.dispose();
  }

  List<Post> _sort(Set<Post> posts) {
    final postList = posts.toList();
    postList.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return postList;
  }

  List<Post> get posts => _sort(_postRepository.posts);
}
