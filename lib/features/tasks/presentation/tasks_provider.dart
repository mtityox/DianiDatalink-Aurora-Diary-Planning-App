import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/local/app_database.dart';
import '../../../data/repositories/task_repository_impl.dart';
import '../../../domain/repositories/task_repository.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return TaskRepositoryImpl(db);
});

class TasksNotifier extends AsyncNotifier<List<Task>> {
  @override
  FutureOr<List<Task>> build() async {
    final repository = ref.watch(taskRepositoryProvider);
    return repository.watchTasks().first;
  }

  Future<void> addTask(String title, {int priority = 1, DateTime? dueDate, int? categoryId}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(taskRepositoryProvider);
      await repository.addTask(title, priority: priority, dueDate: dueDate, categoryId: categoryId);
      return repository.watchTasks().first;
    });
  }

  Future<void> toggleTask(Task task) async {
    state = await AsyncValue.guard(() async {
      final repository = ref.read(taskRepositoryProvider);
      await repository.toggleTaskCompletion(task);
      return repository.watchTasks().first;
    });
  }

  Future<void> deleteTask(int id) async {
    state = await AsyncValue.guard(() async {
      final repository = ref.read(taskRepositoryProvider);
      await repository.deleteTask(id);
      return repository.watchTasks().first;
    });
  }
}

final tasksProvider = AsyncNotifierProvider<TasksNotifier, List<Task>>(() {
  return TasksNotifier();
});
