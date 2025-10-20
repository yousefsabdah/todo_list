import 'package:todo/data/services/providers/task/provider.dart';
import 'package:todo/models/task.dart';

class TaskRepository {
 final TaskProvider taskProvider;
  TaskRepository({required this.taskProvider});
  List<Task> readTasks() => taskProvider.readTasks();
  void writeTasks(List<Task> tasks) => taskProvider.writeTasks(tasks);
}
