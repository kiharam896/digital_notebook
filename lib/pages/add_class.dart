import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:leoNotes/database/classes_database_helper.dart';
import 'package:leoNotes/models/class_category_model.dart';

class AddClass extends StatefulWidget {
  final Map<String, dynamic>? myClass;
  const AddClass({super.key, this.myClass});

  @override
  State<AddClass> createState() => _AddClassState();
}

class _AddClassState extends State<AddClass> {
  final TextEditingController _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final ClassesDatabaseHelper classDbHelper = ClassesDatabaseHelper();

  @override
  void initState() {
    super.initState();

    if (widget.myClass != null) {
      _controller.text = widget.myClass!['className'];
    }
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is removed from
    // the widget tre
    _controller.dispose();
    super.dispose();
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
            (widget.myClass == null)
                ? 'Add Class'
                : 'Edit ${widget.myClass!['className']} Notes',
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
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 150.0,
              decoration: BoxDecoration(color: Colors.grey.shade200),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "please enter some text";
                            } else {
                              return null;
                            }
                          },
                          controller: _controller,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.blue),
                            ),
                            labelText: 'Class Name',
                            labelStyle: TextStyle(color: Colors.black),
                            hintText: 'Enter class name',
                          ),
                        ),
                      ),
                      SizedBox(width: 16.0),
                      ElevatedButton.icon(
                        icon: Icon(Icons.save_as_rounded, color: Colors.white),
                        onPressed: () async {
                          // Validate returns true if the form is valid, or false otherwise.
                          if (_formKey.currentState!.validate()) {
                            if (widget.myClass == null) {
                              // add class
                              ClassCategoryModel classCategory =
                                  ClassCategoryModel(
                                    className: _controller.text,
                                  );
                              int id = await classDbHelper.addClassCategory(
                                classCategory,
                              );
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Class added'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                                Navigator.pop(context, id);
                              }
                            } else {
                              // update class
                              ClassCategoryModel classCategory =
                                  ClassCategoryModel(
                                    className: _controller.text,
                                    classId: widget.myClass!['classId'],
                                  );
                              int id = await classDbHelper.updateClassCategory(
                                classCategory,
                              );

                              //log('updates class id: $id');
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Class updated'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                                Navigator.pop(context, id);
                              }
                            }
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
                          (widget.myClass == null) ? 'Save' : 'Update',
                          style: TextStyle(fontSize: 20.0, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
