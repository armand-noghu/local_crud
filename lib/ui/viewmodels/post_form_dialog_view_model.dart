import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:local_crud/business/models/post.dart';
import 'package:local_crud/data/repositories/post_repository.dart';
import 'package:uuid/uuid.dart';

class PostFormDialogViewModel extends ChangeNotifier {
  final PostRepository _postRepository = GetIt.I<PostRepository>();
  final String? postId;

  PostFormDialogViewModel(this.postId) {
    _postRepository.addListener(notifyListeners);
  }

  @override
  void dispose() {
    _postRepository.removeListener(notifyListeners);
    super.dispose();
  }

  Post? get post =>
      postId != null ? _postRepository.getPostById(postId!) : null;

  bool get isEditing => post != null;

  void createPost({required String title, required String content}) {
    final post = Post(
      id: const Uuid().v4(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
    );
    _postRepository.addPost(post);
  }

  void updatePost({required String title, required String content}) {
    if (post != null) {
      final newPost = Post(
        id: post!.id,
        title: title,
        content: content,
        createdAt: post!.createdAt,
      );
      _postRepository.updatePost(post!, newPost);
    }
  }
}
