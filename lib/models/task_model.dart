class TaskModel {
  final int? id;
  final String title;
  final bool done;

  TaskModel({this.id, required this.title, required this.done});

  TaskModel copyWith({int? id, String? title, bool? done}) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      done: done ?? this.done,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'done': done ? 1 : 0,
  };

  static TaskModel fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      title: map['title'],
      done: map['done'] == 1,
    );
  }
}
