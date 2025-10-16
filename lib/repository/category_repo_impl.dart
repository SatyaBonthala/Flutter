import 'package:todo_app/entities/category_entity.dart';
import 'package:todo_app/repository/category_repository.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

final class CategoryRepoImpl extends CategoryRepository {
  @override
 Future<CategoryEntity> createCategory({
   required CategoryEntity category,
   }) async {
    // TODO: implement createCategory
    final input = category;
    final Directory appDocumentDir = await getApplicationDocumentsDirectory() as Directory;
    final List<FileSystemEntity> files = appDocumentDir.listSync();
    final categoryFile = File('${appDocumentDir.path}/categories');
    if(!(await categoryFile.exists())) {
      await categoryFile.create();
    }
    final updatedFile=await categoryFile.writeAsString(
      input.toMap().toString(),
      mode: FileMode.append,
    );
    return input;
  }

  @override
  Future<CategoryEntity> editCategory({required CategoryEntity category}) {
    // TODO: implement editCategory
    throw UnimplementedError();
  }

  @override
  Future<bool> deleteCategory({required CategoryEntity category}) {
    // TODO: implement deleteCategory
    throw UnimplementedError();
  }

  @override
  Future<List<CategoryEntity>> loadCategories() async {
    // TODO: implement loadCategories
    throw UnimplementedError();
  }
}