import 'package:todos_bloc_app/domain/entities/todo_entity.dart';

abstract class TodosRepository {
  Future<List<TodoEntity>> getTodos();
}
