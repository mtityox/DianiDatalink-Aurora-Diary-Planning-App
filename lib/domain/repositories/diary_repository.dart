import '../../data/local/app_database.dart';

abstract class DiaryRepository {
  Stream<List<DiaryEntry>> watchEntries();
  Future<int> addEntry({
    required String title,
    required String content,
    required String mood,
    int? categoryId,
  });
  Future<int> removeEntry(int id);
}
