import 'package:drift/drift.dart';
import '../../domain/repositories/diary_repository.dart';
import '../local/app_database.dart';

class DiaryRepositoryImpl implements DiaryRepository {
  final AppDatabase _db;

  DiaryRepositoryImpl(this._db);

  @override
  Stream<List<DiaryEntry>> watchEntries() => _db.watchAllDiaryEntries();

  @override
  Future<int> addEntry({
    required String title,
    required String content,
    required String mood,
    int? categoryId,
  }) {
    return _db.insertDiaryEntry(DiaryEntriesCompanion.insert(
      title: title,
      content: content,
      mood: mood,
      timestamp: DateTime.now(),
      categoryId: Value(categoryId),
    ));
  }

  @override
  Future<int> removeEntry(int id) => _db.deleteDiaryEntry(id);
}
