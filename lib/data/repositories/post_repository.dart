import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:local_crud/business/models/post.dart';

class PostRepository extends ChangeNotifier {
  Set<Post> _posts = {};

  set posts(Set<Post> posts) {
    _posts = posts;
    notifyListeners();
  }

  Set<Post> get posts => _posts;

  Post? getPostById(String postId) => _posts.firstWhereOrNull((post) => post.id == postId);

  void addPost(Post post) {
    _posts.add(post);
    notifyListeners();
  }

  void updatePost(Post oldPost, Post newPost) {
    _posts.remove(oldPost);
    _posts.add(newPost);
    notifyListeners();
  }

  void removePost(Post post) {
    _posts.remove(post);
    notifyListeners();
  }
}