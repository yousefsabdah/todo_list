import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  late GetStorage _box;

  Future<StorageService> init() async {
    // ✅ Ensure GetStorage is initialized before use
    await GetStorage.init();
    _box = GetStorage();

    // Optional: create a key if it doesn't exist
    await _box.writeIfNull('TaskKey', []);

    print('✅ StorageService initialized');
    return this;
  }

  /// Read a value from storage
  T? read<T>(String key) => _box.read<T>(key);

  /// Write a value to storage (awaitable)
  Future<void> write(String key, dynamic value) async {
    await _box.write(key, value);
  }

  /// Optional helper to clear storage
  Future<void> erase() async {
    await _box.erase();
  }
}
