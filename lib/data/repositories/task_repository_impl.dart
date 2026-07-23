import 'package:drift/drift.dart';
import '../../domain/repositories/task_repository.dart';
import '../local/app_database.dart';

class TaskRepositoryImpl implements TaskRepository {
  final AppDatabase _db;

  TaskRepositoryImpl(this._db);

  @override
  Stream<List<Task>> watchTasks() => _db.watchAllTasks();

  @override
  Future<int> addTask(String title, {int priority = 1, DateTime? dueDate, int? categoryId}) {
    return _db.insertTask(TasksCompanion.insert(
      title: title,
      priority: Value(priority),
      dueDate: Value(dueDate),
      categoryId: Value(categoryId),
    ));
  }

  @override
  Future<bool> toggleTaskCompletion(Task task) {
    return _db.updateTask(task.copyWith(isCompleted: !task.isCompleted));
  }

  @override
  Future<int> deleteTask(int id) => _db.deleteTask(id);
}
