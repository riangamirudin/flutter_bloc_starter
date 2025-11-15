import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../../../core/errors/exceptions.dart';
import '../models/example_model.dart';

/// Local data source untuk example (cache)
abstract class ExampleLocalDataSource {
  Future<List<ExampleModel>> getCachedExamples();
  Future<void> cacheExamples(List<ExampleModel> examples);
  Future<void> clearCache();
}

@LazySingleton(as: ExampleLocalDataSource)
class ExampleLocalDataSourceImpl implements ExampleLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String cacheKey = 'cached_examples';

  ExampleLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<List<ExampleModel>> getCachedExamples() async {
    try {
      final jsonString = sharedPreferences.getString(cacheKey);
      if (jsonString == null) {
        throw CacheException('No cached data found');
      }
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList
          .map((json) => ExampleModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw CacheException('Failed to get cached examples: ${e.toString()}');
    }
  }

  @override
  Future<void> cacheExamples(List<ExampleModel> examples) async {
    try {
      final jsonString = json.encode(
        examples.map((example) => example.toJson()).toList(),
      );
      await sharedPreferences.setString(cacheKey, jsonString);
    } catch (e) {
      throw CacheException('Failed to cache examples: ${e.toString()}');
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      await sharedPreferences.remove(cacheKey);
    } catch (e) {
      throw CacheException('Failed to clear cache: ${e.toString()}');
    }
  }
}

