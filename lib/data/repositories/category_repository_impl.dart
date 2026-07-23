import 'package:drift/drift.dart';
import '../../domain/repositories/category_repository.dart';
import '../local/app_database.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final AppDatabase _db;

  CategoryRepositoryImpl(this._db);

  @override
  Stream<List<Category>> watchCategories() => _db.watchAllCategories();

  @override
  Future<int> addCategory(String name, String colorHex) {
    return _db.insertCategory(CategoriesCompanion.insert(
      name: name,
      colorHex: colorHex,
    ));
  }

  @override
  Future<bool> removeCategory(int id) => _db.deleteCategory(id);
}
