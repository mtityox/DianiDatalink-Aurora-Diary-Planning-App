import '../../data/local/app_database.dart';

abstract class CategoryRepository {
  Stream<List<Category>> watchCategories();
  Future<int> addCategory(String name, String colorHex);
  Future<bool> removeCategory(int id);
}
