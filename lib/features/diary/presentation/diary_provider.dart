import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/local/app_database.dart';
import '../../../data/repositories/diary_repository_impl.dart';
import '../../../domain/repositories/diary_repository.dart';
import '../../../core/services/ai_service.dart';

final diaryRepositoryProvider = Provider<DiaryRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return DiaryRepositoryImpl(db);
});

class DiaryNotifier extends AsyncNotifier<List<DiaryEntry>> {
  @override
  FutureOr<List<DiaryEntry>> build() async {
    final repository = ref.watch(diaryRepositoryProvider);
    // Drift watch().first for initial build, but usually we'd use a stream provider 
    // for continuous updates. For AsyncNotifier, we'll fetch once and can trigger refresh.
    return repository.watchEntries().first;
  }

  Future<void> addEntry({
    required String title,
    required String content,
    required String mood,
    int? categoryId,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(diaryRepositoryProvider);
      await repository.addEntry(
        title: title,
        content: content,
        mood: mood,
        categoryId: categoryId,
      );
      return repository.watchEntries().first;
    });
  }

  Future<void> deleteEntry(int id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(diaryRepositoryProvider);
      await repository.removeEntry(id);
      return repository.watchEntries().first;
    });
  }

  Future<String> getSummary(String content) async {
    final aiService = ref.read(aiServiceProvider);
    return aiService.generateDiarySummary(content);
  }
}

final diaryProvider = AsyncNotifierProvider<DiaryNotifier, List<DiaryEntry>>(() {
  return DiaryNotifier();
});
