import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todos_bloc_app/data/client/dio_client.dart';
import 'package:todos_bloc_app/data/repositories_impl/todos_repository_impl.dart';
import 'package:todos_bloc_app/domain/repositories/todos_repository.dart';
import 'package:todos_bloc_app/presentation/bloc/todos_bloc.dart';
import 'package:todos_bloc_app/presentation/screens/home_screen.dart';

void main() {
  runApp(
    RepositoryProvider<TodosRepository>(
      create: (_) => TodosRepositoryImpl(DioClient.instance),
      child: BlocProvider<TodosBloc>(
        create: (context) => TodosBloc(context.read<TodosRepository>()),
        child: const MainApp(),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
    );
  }
}
