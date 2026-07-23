import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get colorHex => text().withLength(min: 7, max: 9)();
}

class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  IntColumn get priority => integer().withDefault(const Constant(1))();
  DateTimeColumn get dueDate => dateTime().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  IntColumn get categoryId => integer().nullable().references(Categories, #id)();
}

class DiaryEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  TextColumn get content => text().named('body')();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get mood => text()(); // HAPPY, EXCITED, NEUTRAL, SAD, ANGRY
  IntColumn get categoryId => integer().nullable().references(Categories, #id)();
}

@DriftDatabase(tables: [Categories, Tasks, DiaryEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();

          // Pre-populate default categories
          await batch((batch) {
            batch.insertAll(categories, [
              CategoriesCompanion.insert(name: 'Work', colorHex: '#6366F1'),
              CategoriesCompanion.insert(name: 'Personal', colorHex: '#F5C451'),
              CategoriesCompanion.insert(name: 'Ideas', colorHex: '#A78BFA'),
            ]);
          });
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(diaryEntries);
          }
        },
      );

  // Categories CRUD
  Stream<List<Category>> watchAllCategories() => select(categories).watch();
  Future<int> insertCategory(CategoriesCompanion entry) => into(categories).insert(entry);
  Future<bool> deleteCategory(int id) => (delete(categories)..where((t) => t.id.equals(id))).go().then((count) => count > 0);

  // Tasks CRUD
  Stream<List<Task>> watchAllTasks() => select(tasks).watch();
  Future<int> insertTask(TasksCompanion entry) => into(tasks).insert(entry);
  Future<bool> updateTask(Task entry) => update(tasks).replace(entry);
  Future<int> deleteTask(int id) => (delete(tasks)..where((t) => t.id.equals(id))).go();

  // Diary CRUD
  Stream<List<DiaryEntry>> watchAllDiaryEntries() => 
    (select(diaryEntries)..orderBy([(t) => OrderingTerm(expression: t.timestamp, mode: OrderingMode.desc)])).watch();
  Future<int> insertDiaryEntry(DiaryEntriesCompanion entry) => into(diaryEntries).insert(entry);
  Future<int> deleteDiaryEntry(int id) => (delete(diaryEntries)..where((t) => t.id.equals(id))).go();
}

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
