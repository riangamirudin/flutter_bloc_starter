import 'package:injectable/injectable.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/example_model.dart';

/// Remote data source untuk example
abstract class ExampleRemoteDataSource {
  Future<List<ExampleModel>> getExamples();
  Future<ExampleModel> getExampleById(String id);
  Future<ExampleModel> createExample({
    required String name,
    String? description,
  });
  Future<ExampleModel> updateExample({
    required String id,
    String? name,
    String? description,
  });
  Future<void> deleteExample(String id);
}

@LazySingleton(as: ExampleRemoteDataSource)
class ExampleRemoteDataSourceImpl implements ExampleRemoteDataSource {
  final ApiClient apiClient;

  ExampleRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<ExampleModel>> getExamples() async {
    try {
      final response = await apiClient.get('/examples');
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data
          .map((json) => ExampleModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ServerException('Failed to get examples: ${e.toString()}');
    }
  }

  @override
  Future<ExampleModel> getExampleById(String id) async {
    try {
      final response = await apiClient.get('/examples/$id');
      return ExampleModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw ServerException('Failed to get example: ${e.toString()}');
    }
  }

  @override
  Future<ExampleModel> createExample({
    required String name,
    String? description,
  }) async {
    try {
      final response = await apiClient.post(
        '/examples',
        data: {
          'name': name,
          if (description != null) 'description': description,
        },
      );
      return ExampleModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw ServerException('Failed to create example: ${e.toString()}');
    }
  }

  @override
  Future<ExampleModel> updateExample({
    required String id,
    String? name,
    String? description,
  }) async {
    try {
      final Map<String, dynamic> data = {};
      if (name != null && name.isNotEmpty) {
        data['name'] = name;
      }
      if (description != null) {
        data['description'] = description;
      }
      
      final response = await apiClient.put(
        '/examples/$id',
        data: data,
      );
      return ExampleModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw ServerException('Failed to update example: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteExample(String id) async {
    try {
      await apiClient.delete('/examples/$id');
    } catch (e) {
      throw ServerException('Failed to delete example: ${e.toString()}');
    }
  }
}

