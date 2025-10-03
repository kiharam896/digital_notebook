import 'package:leoNotes/models/class_notes_models.dart';

import './database_helper.dart';

class NotesDatabaseHelper {
  Future<List<ClassNotesModels>> getNotesForClass(int classId) async {
    final db = await DatabaseHelper().database;
    List<Map<String, dynamic>> notesList = await db.query(
      'class_notes',
    );

    return notesList.map((e) => ClassNotesModels.fromMap(e)).toList();
  }
Future<List<ClassNotesModels>>   getNotesByClassId(int classId)async{
    final db = await DatabaseHelper().database;
    List<Map<String, dynamic>> notesList = await db.query(
      'class_notes',
      where: 'classId= ?',
      whereArgs: [classId],
      orderBy: 'notesId DESC'
    );

    return notesList.map((e) => ClassNotesModels.fromMap(e)).toList();

  }

  Future<int> addNote(ClassNotesModels notes) async {
    final db = await DatabaseHelper().database;
    int id = await db.insert('class_notes', notes.toMap());
    return id;
  }

  Future<int> updateNote(ClassNotesModels note) async {
    final db = await DatabaseHelper().database;
    int id = await db.update(
      'class_notes',
      note.toMap(),
      where: 'notesId = ?',
      whereArgs: [note.notesId],
    );
    return id;
  }

  Future<int> deleteNote(int noteId) async {
    final db = await DatabaseHelper().database;
    int id = await db.delete(
      'class_notes',
      where: 'notesId = ?',
      whereArgs: [noteId],
    );
    return id;
  }
}
