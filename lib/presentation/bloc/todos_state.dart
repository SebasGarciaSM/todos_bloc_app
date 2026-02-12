import 'package:todos_bloc_app/domain/entities/todo_entity.dart';

sealed class TodosState {}

class TodosInitial extends TodosState {}

class TodosLoading extends TodosState {}

class TodosSuccess extends TodosState {
  final List<TodoEntity> data;
  TodosSuccess(this.data);
}

class TodosError extends TodosState {
  final String message;
  TodosError(this.message);
}
