import 'package:flutter/material.dart';
import 'package:leoNotes/database/notes_database_helper.dart';
import 'package:leoNotes/models/class_notes_models.dart';

class AddNotes extends StatefulWidget {
  final ClassNotesModels? note;
  final int classId;
  const AddNotes({super.key, required this.classId, this.note});

  @override
  State<AddNotes> createState() => _AddNotesState();
}

class _AddNotesState extends State<AddNotes> {
  late TextEditingController _topicController;
  late TextEditingController _descriptionController;
  final _formKey = GlobalKey<FormState>();
  final NotesDatabaseHelper notesDbHelper = NotesDatabaseHelper();

  @override
  void initState() {
    super.initState();
    _topicController = TextEditingController(text: widget.note?.topic ?? '');
    _descriptionController = TextEditingController(
      text: widget.note?.description ?? '',
    );
  }

  @override
  void dispose() {
    _topicController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _deleteNote() async {
    final confirmDelete = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete note'),
        content: Text('This is an alert dialog.Are you sure you want to proceed?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmDelete == true && widget.note != null) {
      await notesDbHelper.deleteNote(widget.note!.notesId!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Note deleted'),
            backgroundColor: Colors.redAccent,
          ),
        );
        Navigator.pop(context, 'deleted');
      }
    }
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
            widget.note == null ? 'Add Notes' : 'Edit Notes',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            decoration: BoxDecoration(color: Colors.grey.shade200),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "please enter Topic";
                      } else {
                        return null;
                      }
                    },
                    controller: _topicController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.green),
                      ),
                      labelText: 'Topic',
                      labelStyle: TextStyle(color: Colors.black),
                      hintText: 'Enter Topic',
                    ),
                  ),
                  SizedBox(height: 16.0),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 10,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "please enter Description";
                      } else {
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.green),
                      ),
                      labelText: 'Description',
                      labelStyle: TextStyle(color: Colors.black),
                      hintText: 'Enter Description',
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            (widget.note != null)
                                ? ElevatedButton.icon(
                                    icon: Icon(
                                      Icons.delete,
                                      color: Colors.white,
                                    ),
                                    onPressed: () async {
                                      // logic to delete this note
                                      _deleteNote();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 24.0,
                                        vertical: 12.0,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          8.0,
                                        ),
                                      ),
                                    ),
                                    label: Text(
                                      'Delete',
                                      style: TextStyle(
                                        fontSize: 16.0,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                : Text(''),
                            ElevatedButton.icon(
                              icon: Icon(Icons.save, color: Colors.white),
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  // either save or update notes
                                  if (widget.note == null) {
                                    ClassNotesModels classNote =
                                        ClassNotesModels(
                                          classId: widget.classId,
                                          topic: _topicController.text,
                                          description:
                                              _descriptionController.text,
                                        );
                                    int id = await notesDbHelper.addNote(
                                      classNote,
                                    );
                                    if (mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('Notes added'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                      Navigator.pop(context, id);
                                    }
                                  } else {
                                    ClassNotesModels updatenote =
                                        ClassNotesModels(
                                          notesId: widget.note!.notesId,
                                          classId: widget.classId,
                                          topic: _topicController.text,
                                          description:
                                              _descriptionController.text,
                                        );
                                    int id = await notesDbHelper.updateNote(
                                      updatenote,
                                    );
                                    if (mounted) {
                                    ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('Notes updated'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    Navigator.pop(context, id);
                                    }
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24.0,
                                  vertical: 12.0,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              label: Text(
                                widget.note == null ? 'Save' : 'update',
                                style: TextStyle(
                                  fontSize: 16.0,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
