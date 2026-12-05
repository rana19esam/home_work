import 'package:dio/dio.dart';
import '../../core/network/api_error_handler.dart';
import '../models/category_model.dart';

class CategoryRepository {
  final Dio _dio;

  CategoryRepository(this._dio);

  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get('/api/Categories');
      final list = response.data as List<dynamic>;
      return list
          .map((item) => CategoryModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception(ApiErrorHandler.parseDioError(e));
    }
  }

  Future<CategoryModel> createCategory({
    required String name,
    String? description,
  }) async {
    try {
      final response = await _dio.post(
        '/api/Categories',
        data: {
          'name': name,
          'description': (description == null || description.trim().isEmpty)
              ? null
              : description.trim(),
        },
      );
      return CategoryModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(ApiErrorHandler.parseDioError(e));
    }
  }

  Future<CategoryModel> updateCategory({
    required int id,
    String? name,
    String? description,
  }) async {
    try {
      final response = await _dio.put(
        '/api/Categories/$id',
        data: {
          if (name != null) 'name': name,
          'description': (description == null || description.trim().isEmpty)
              ? null
              : description.trim(),
        },
      );
      return CategoryModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(ApiErrorHandler.parseDioError(e));
    }
  }

  Future<void> deleteCategory(int id) async {
    try {
      await _dio.delete('/api/Categories/$id');
    } on DioException catch (e) {
      throw Exception(ApiErrorHandler.parseDioError(e));
    }
  }
}