import 'package:get/get.dart';
import '../../../data/models/todo_model.dart';
import '../../../data/services/hive_service.dart';

class TodoController extends GetxController {
  final HiveService _hiveService = HiveService();

  final todos = <Todo>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initHive();
  }

  Future<void> _initHive() async {
    await _hiveService.init();
    loadTodos();
  }

  void loadTodos() {
    todos.value = _hiveService.getTodos();
  }

  Future<void> addTodo(String title) async {
    final todo = Todo(title: title);
    await _hiveService.addTodo(todo);
    loadTodos();
  }

  Future<void> toggleTodo(int index) async {
    final todo = todos[index];
    final updated = todo.copyWith(isDone: !todo.isDone);
    await _hiveService.updateTodo(index, updated);
    loadTodos();
  }

  Future<void> deleteTodo(int index) async {
    await _hiveService.deleteTodo(index);
    loadTodos();
  }
}
