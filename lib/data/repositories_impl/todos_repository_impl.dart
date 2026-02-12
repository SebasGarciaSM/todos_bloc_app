import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:todos_bloc_app/data/models/todo.dart';
import 'package:todos_bloc_app/domain/entities/todo_entity.dart';
import 'package:todos_bloc_app/domain/repositories/todos_repository.dart';

class TodosRepositoryImpl implements TodosRepository {
  final Dio _dio;
  TodosRepositoryImpl(this._dio);

  @override
  Future<List<TodoEntity>> getTodos() async {
    try {
      final response = await _dio.get('/todos');

      final List<dynamic> data = response.data;
      return data.map((item) => Todo.fromJson(item).toDomain()).toList();
    } on DioException catch (e) {
      final errorMessage = _handleDioError(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }

    // final url = Uri.parse("");

    // try {
    //   final response = await http.get(url);

    //   if (response.statusCode == 200) {
    //     List<dynamic> data = jsonDecode(response.body);
    //     return data.map((item) => Todo.fromJson(item).toDomain()).toList();
    //   } else {
    //     throw Exception("Couldn't fetch data");
    //   }
    // } catch (e) {
    //   throw Exception(e.toString());
    // }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return "Check your internet connection";
      case DioExceptionType.badResponse:
        return "Server error: ${e.response?.statusCode}";
      default:
        return "Something went wrong";
    }
  }
}
