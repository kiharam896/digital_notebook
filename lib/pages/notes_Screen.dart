import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:leoNotes/database/classes_database_helper.dart';
import 'package:leoNotes/database/notes_database_helper.dart';
import 'package:leoNotes/models/class_notes_models.dart';
import 'package:leoNotes/pages/Add%20Notes.dart';
import 'package:leoNotes/pages/add_class.dart';

class NotesScreen extends StatefulWidget {
  final Map<String, dynamic> myClass;
  const NotesScreen({super.key, required this.myClass});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<ClassNotesModels> notes = [];
  //List<Map<String, String>> notes = [];

  final NotesDatabaseHelper notesDbHelper = NotesDatabaseHelper();
  final ClassesDatabaseHelper classDbHelper = ClassesDatabaseHelper();

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void loadNotes() async {
    int classId = widget.myClass['classId'];
    final result = await notesDbHelper.getNotesByClassId(classId);
    log('notes $result');
    setState(() {
      notes = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/bg/bg1.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(
            '${widget.myClass['className']} Notes',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.green,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    icon: Icon(Icons.add, color: Colors.white),
                    onPressed: () async {
                      final result = await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              AddNotes(classId: widget.myClass['classId']),
                        ),
                      );
                      if (result != null) {
                        loadNotes();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    label: Text(
                      'Add Notes',
                      style: TextStyle(fontSize: 20.0, color: Colors.white),
                    ),
                  ),
                  SizedBox(width: 10),
                  Flexible(
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.edit, color: Colors.white),
                      onPressed: () async {
                        final result = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                AddClass(myClass: widget.myClass),
                          ),
                        );
                        if (!mounted || result == null) return;
                        Navigator.pop(context, result);
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(120, 50),
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      label: Text(
                        'Edit ${widget.myClass['className']}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        softWrap: false,
                        style: TextStyle(fontSize: 20.0, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: notes.isEmpty
                    ? Center(
                        child: Text(
                          "No notes added yet",
                          style: TextStyle(color: Colors.black),
                        ),
                      )
                    : ListView.builder(
                        itemCount: notes.length,
                        itemBuilder: (context, index) {
                          final note = notes[index];
                          return Card(
                            color: Colors.green,
                            child: ListTile(
                              title: Text(
                                note.topic,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                softWrap: false,
                                note.description ?? '',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              onTap: () async {
                                final result = await Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => AddNotes(
                                      classId: widget.myClass['classId'],
                                      note: notes[index],
                                    ),
                                  ),
                                );
                                if (result != null) {
                                  loadNotes();
                                }
                              },
                              
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
