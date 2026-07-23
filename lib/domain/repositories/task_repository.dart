import '../../data/local/app_database.dart';

abstract class TaskRepository {
  Stream<List<Task>> watchTasks();
  Future<int> addTask(String title, {int priority = 1, DateTime? dueDate, int? categoryId});
  Future<bool> toggleTaskCompletion(Task task);
  Future<int> deleteTask(int id);
}
