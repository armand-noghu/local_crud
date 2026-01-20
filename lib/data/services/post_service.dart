import 'package:local_crud/business/models/post.dart';
import 'package:local_crud/data/repositories/post_repository.dart';

import 'package:get_it/get_it.dart';
import 'package:local_crud/data/services/utils/shared_preferences.dart';

class PostService {
  final PostRepository _postRepository = GetIt.I<PostRepository>();
  final SharedPreferences _sharedPreferences = GetIt.I<SharedPreferences>();

  PostService() {
    _postRepository.addListener(_syncPosts);
  }

  void _syncPosts() async {
    await _sharedPreferences.set('posts', _postRepository.posts);
  }

  void dispose() => _postRepository.removeListener(_syncPosts);

  Future<void> initialize() async {
    _postRepository.posts = await _sharedPreferences.get('posts') ?? <Post>{};
  }
}
