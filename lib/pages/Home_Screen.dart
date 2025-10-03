import 'dart:developer';
import 'package:leoNotes/database/classes_database_helper.dart';
import 'package:leoNotes/models/class_category_model.dart';
import 'package:path/path.dart';
import 'package:flutter/material.dart';
import 'package:leoNotes/pages/add_class.dart';
import 'package:leoNotes/pages/notes_Screen.dart';
import 'package:sqflite/sqflite.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ClassCategoryModel> classes = [];

  late Database _database;
  final ClassesDatabaseHelper classDbHelper = ClassesDatabaseHelper();

  @override
  void initState() {
    super.initState();
    // database initialization goes here
    _loadClassCategories();
  }

  _loadClassCategories() async {
    final classCategories = await classDbHelper.getAllClassCategories();
    setState(() {
      classes = classCategories;
      log('classes:$classes');
    });
  }

  /* void updateClass(int index, updatedName) async {
    if (_formKey.currentState?.validate() ?? false) {
      int id = classes[index]['class_id'];
      await _database.update(
        'class_categories',
        {'class_name': updatedName},
        where: 'class_id = ?',
        whereArgs: [classes[selectedIndex!]['id']],
      );

      setState(() {
        classes[selectedIndex!] = {'className': _controller.text.trim()};
        selectedIndex = null;
        _controller.clear();
      });
    }
  } */

  /* void deleteClass(int classId) {
    _database
        .delete('class_categories', where: 'class_id = ?', whereArgs: [classId])
        .then((_) {
          log('Class deleted with ID: $classId');
        });

    int index = classes.indexWhere((element) => element['class_id'] == classId);

    setState(() {
      classes.removeAt(index);
    });
  } */

  /* void addClass(String className) async {
    int id = await _database.insert('class_categories', {
      'class_name': className,
    });
    log('Class added with class_id: $id');

    setState(() {
      classes.add({'class_id': id, 'class_name': className});
    });
  } */

  void showDeleteAlertDialog(BuildContext context, index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete class'),
          content: Text(
            'This is an alert dialog. Are you sure you want to proceed?',
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('delete'),
              onPressed: () {
                // Handle the action and close the dialog
                setState(() {
                  classes.removeAt(index);
                  Navigator.of(context).pop();

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('class deleted'),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                });
              },
            ),
          ],
        );
      },
    );
  }

  //add show alert dialog here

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
          title: const Text(
            'LeoNotes',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.green,
        ),

        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: ElevatedButton.icon(
                icon: Icon(Icons.add, color: Colors.white),
                onPressed: () async {
                  final result = await Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => AddClass()));
                  if (result != null) {
                    _loadClassCategories();
                  }
                },
                label: Text(
                  'Add Class',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 120,
                    vertical: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(22.0),
                child: ListView.builder(
                  itemCount: classes.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: Colors.green,
                      child: ListTile(
                        onTap: () async {
                          final result = await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => NotesScreen(
                                myClass: {
                                  'classId': classes[index].classId,
                                  'className': classes[index].className,
                                },
                              ),
                            ),
                          );
                          if (result != null) {
                            _loadClassCategories();
                          }
                        },
                        title: Text(
                          '${index + 1}. ${classes[index].className}',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.black),
                          onPressed: () async {
                            int id = await classDbHelper.deleteClassCategory(
                              classes[index].classId!,
                            );
                            showDeleteAlertDialog(context, index);
                            //log('deleted class id: $id');
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
