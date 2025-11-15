import 'package:injectable/injectable.dart';
import '../repositories/example_repository.dart';
import '../../../../core/utils/result.dart';

/// Use case untuk delete example
@injectable
class DeleteExampleUseCase {
  final ExampleRepository repository;

  DeleteExampleUseCase(this.repository);

  Future<Result<void>> call(String id) async {
    return await repository.deleteExample(id);
  }
}

