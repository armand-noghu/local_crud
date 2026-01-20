import 'package:get_it/get_it.dart';
import 'package:local_crud/data/repositories/post_repository.dart';
import 'package:local_crud/data/services/utils/shared_preferences.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<PostRepository>(() => PostRepository());
  getIt.registerSingletonAsync<SharedPreferences>(() async {
    return await SharedPreferences.getInstance();
  });
}
