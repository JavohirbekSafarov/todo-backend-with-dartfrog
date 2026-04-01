import 'package:todos_data_source/todos_data_source.dart';
import 'package:uuid/uuid.dart';

/// {@template in_memory_todos_data_source}
/// An  in-memory implementation of the TodosDataSource interface :)
/// {@endtemplate}
class InMemoryTodosDataSource implements TodosDataSource {
  final _cache = <String, Todo>{};

  @override
  Future<Todo> create(Todo todo) {
    final id = const Uuid().v4();
    final createTodo = todo.copyWith(id: id);
    _cache[id] = createTodo;
    return Future.value(createTodo);
  }

  @override
  Future<void> delete(String id) {
    _cache.remove(id);
    return Future.value();
  }

  @override
  Future<Todo?> read(String id) {
    return Future.value(_cache[id]);
  }

  @override
  Future<List<Todo>> readAll() {
    return Future.value(_cache.values.toList());
  }

  @override
  Future<Todo> update(String id, Todo todo) {
    final updatedTodo = todo.copyWith(id: id);
    _cache[id] = updatedTodo;
    return Future.value(updatedTodo);
  }
}
