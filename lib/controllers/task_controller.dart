import 'package:flutter/foundation.dart';
import 'package:todo_list/services/db_services.dart';
import '../models/task_model.dart';

class TaskController extends ChangeNotifier {
  final DbService _db = DbService();

  List<TaskModel> items = [];
  bool loading = false;

  Future<void> load() async {
    loading = true;
    notifyListeners();
    items = await _db.getAll();
    loading = false;
    notifyListeners();
  }

  Future<void> add(String title) async {
    await _db.insert(TaskModel(title: title, done: false));
    await load();
  }

  Future<void> toggle(TaskModel t) async {
    await _db.update(t.copyWith(done: !t.done));
    await load();
  }

  Future<void> remove(int id) async {
    await _db.delete(id);
    await load();
  }
}
