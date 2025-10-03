class ClassNotesModels {
  final int? notesId;
  final int classId;
  final String topic;
  final String? description;

  ClassNotesModels({
    this.notesId,
    required this.classId,
    required this.topic,
    this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'notesId': notesId,
      'classId': classId,
      'topic': topic,
      'description': description,
    };
  }

  factory ClassNotesModels.fromMap(Map<String, dynamic> map) {
    return ClassNotesModels(
      notesId: map['notesId'] as int?,
      classId: map['classId'] as int,
      topic: map['topic'] as String,
      description: map['description'] as String,
    );
  }
}
