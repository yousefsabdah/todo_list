import 'dart:convert';

import 'package:get/get.dart';
import 'package:todo/data/services/storage/services.dart';
import 'package:todo/models/task.dart';

class TaskProvider {
  final _storage = Get.find<StorageService>();

  List<Task> readTasks() {
    final data = _storage.read('TaskKey');

    if (data == null || data.toString().isEmpty) {
      print(data);
      return <Task>[]; // return empty list if nothing stored
    }

    final decoded = jsonDecode(data.toString());

    if (decoded is List) {
      return decoded.map((e) => Task.fromJson(e)).toList();
    }

    // fallback in case the decoded data isn't a list
    return <Task>[];
  }

  void writeTasks(List<Task> tasks) {
        print(tasks);
    _storage.write('TaskKey', jsonEncode(tasks));
  }
}
