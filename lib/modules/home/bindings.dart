import 'package:get/get.dart';
import 'package:todo/data/services/providers/task/provider.dart';
import 'package:todo/data/services/storage/repository.dart';
import 'package:todo/data/services/storage/services.dart';
import 'package:todo/modules/home/controllers/home_controller.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => HomeController(
        taskRepository: TaskRepository(taskProvider: TaskProvider()),
      ),
    );
      Get.lazyPut(
      () => StorageService());
 
  
  }
}
