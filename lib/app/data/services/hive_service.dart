import 'package:hive_flutter/hive_flutter.dart';
import '../models/todo_model.dart';

class HiveService {
  static const String todoBoxName = 'todo_box';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(todoBoxName);
  }

  Box get _box => Hive.box(todoBoxName);

  List<Todo> getTodos() {
    return _box.values
        .map((e) => Todo.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> addTodo(Todo todo) async {
    await _box.add(todo.toMap());
  }

  Future<void> updateTodo(int index, Todo todo) async {
    await _box.putAt(index, todo.toMap());
  }

  Future<void> deleteTodo(int index) async {
    await _box.deleteAt(index);
  }
}
