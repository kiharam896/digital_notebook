import 'package:leoNotes/models/class_category_model.dart';

import './database_helper.dart';

class ClassesDatabaseHelper {
  Future<List<ClassCategoryModel>> getAllClassCategories() async {
    final db = await DatabaseHelper().database;
    List<Map<String, dynamic>> classCategoriesList = await db.query(
      'class_categories',
      orderBy: 'classId DESC'
    );

    return classCategoriesList
        .map((e) => ClassCategoryModel.fromMap(e))
        .toList();
  }

  //insert a class to the database
  Future<int> addClassCategory(ClassCategoryModel ClassCategory) async {
    final db = await DatabaseHelper().database;
    int id = await db.insert('class_categories', ClassCategory.toMap());
    return id;
  }

  //update a class
 Future<int> updateClassCategory(ClassCategoryModel ClassCategory) async {
    final db = await DatabaseHelper().database;
    int id = await db.update(
      'class_categories',
      ClassCategory.toMap(),
      where: 'classId = ?',
      whereArgs: [ClassCategory.classId],
    );
    return id;
  }

  //delete a class
  Future<int> deleteClassCategory(int classId) async {
    final db = await DatabaseHelper().database;
    int id = await db.delete(
      'class_categories',
      where: 'classId = ?',
      whereArgs: [classId],
    );
    return id;
  }
}
