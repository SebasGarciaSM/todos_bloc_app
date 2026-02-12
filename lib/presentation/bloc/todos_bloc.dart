import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todos_bloc_app/domain/repositories/todos_repository.dart';
import 'package:todos_bloc_app/presentation/bloc/todos_events.dart';
import 'package:todos_bloc_app/presentation/bloc/todos_state.dart';

class TodosBloc extends Bloc<TodosEvents, TodosState> {
  final TodosRepository repository;

  TodosBloc(this.repository) : super(TodosInitial()) {
    on<LoadTodosEvent>((event, emit) async {
      emit(TodosLoading());
      try {
        final data = await repository.getTodos();
        emit(TodosSuccess(data));
      } catch (e) {
        emit(TodosError(e.toString()));
      }
    });
  }
}
