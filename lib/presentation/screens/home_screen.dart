import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todos_bloc_app/presentation/bloc/todos_bloc.dart';
import 'package:todos_bloc_app/presentation/bloc/todos_events.dart';
import 'package:todos_bloc_app/presentation/bloc/todos_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Screen"),
      ),
      body: BlocBuilder<TodosBloc, TodosState>(
        builder: (context, state) {
          switch (state) {
            case TodosInitial():
              return Center(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<TodosBloc>().add(LoadTodosEvent());
                  },
                  child: Text("Fetch data"),
                ),
              );
            case TodosLoading():
              return Center(
                child: CircularProgressIndicator(),
              );
            case TodosSuccess():
              return ListView.separated(
                itemCount: state.data.length,
                separatorBuilder: (context, index) => Divider(),
                itemBuilder: (context, index) {
                  final todo = state.data[index];
                  return ListTile(
                    title: Text(todo.title),
                  );
                },
              );
            case TodosError():
              return Center(
                child: Text(state.message),
              );
          }
        },
      ),
    );
  }
}
