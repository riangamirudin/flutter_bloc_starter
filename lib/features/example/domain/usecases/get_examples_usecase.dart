import 'package:injectable/injectable.dart';
import '../entities/example_entity.dart';
import '../repositories/example_repository.dart';
import '../../../../core/utils/result.dart';

/// Use case untuk mendapatkan semua examples
@injectable
class GetExamplesUseCase {
  final ExampleRepository repository;

  GetExamplesUseCase(this.repository);

  Future<Result<List<ExampleEntity>>> call() async {
    return await repository.getExamples();
  }
}

