import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:local_crud/business/models/post.dart';
import 'package:local_crud/data/repositories/post_repository.dart';

class PostDeleteDialogViewModel extends ChangeNotifier {
  final PostRepository _postRepository = GetIt.I<PostRepository>();
  final String postId;

  PostDeleteDialogViewModel(this.postId) {
    _postRepository.addListener(notifyListeners);
  }

  @override
  void dispose() {
    _postRepository.removeListener(notifyListeners);
    super.dispose();
  }

  Post? get post => _postRepository.getPostById(postId);

  void deletePost() {
    if (post != null) {
      _postRepository.removePost(post!);
    }
  }
}
