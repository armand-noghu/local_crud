import 'package:hive_flutter/hive_flutter.dart';

class SharedPreferences {
  final Box _box;

  SharedPreferences._(this._box);

  static Future<SharedPreferences> getInstance() async {
    final box = await Hive.openBox('shared_preferences');
    return SharedPreferences._(box);
  }

  Future<void> set(String key, dynamic value) async {
    await _box.put(key, value);
  }

  dynamic get(String key) {
    return _box.get(key);
  }
}