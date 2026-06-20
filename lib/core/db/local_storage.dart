import 'dart:convert';
import 'package:get_storage/get_storage.dart';

class LocalStorage {
  final GetStorage _box;

  LocalStorage({GetStorage? box}) : _box = box ?? GetStorage();

  Future<void> write(String key, dynamic value) async {
    await _box.write(key, jsonEncode(value));
  }

  T? read<T>(String key) {
    final raw = _box.read(key);
    if (raw == null) return null;
    return jsonDecode(raw) as T;
  }

  Future<void> remove(String key) async {
    await _box.remove(key);
  }

  Future<void> clear() async {
    await _box.erase();
  }
}
