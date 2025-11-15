import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_examples_usecase.dart';
import '../../domain/usecases/get_example_by_id_usecase.dart';
import '../../domain/usecases/create_example_usecase.dart';
import '../../domain/usecases/update_example_usecase.dart';
import '../../domain/usecases/delete_example_usecase.dart';
import 'example_event.dart';
import 'example_state.dart';

/// BLoC untuk mengelola state example
class ExampleBloc extends Bloc<ExampleEvent, ExampleState> {
  final GetExamplesUseCase getExamplesUseCase;
  final GetExampleByIdUseCase getExampleByIdUseCase;
  final CreateExampleUseCase createExampleUseCase;
  final UpdateExampleUseCase updateExampleUseCase;
  final DeleteExampleUseCase deleteExampleUseCase;

  ExampleBloc({
    required this.getExamplesUseCase,
    required this.getExampleByIdUseCase,
    required this.createExampleUseCase,
    required this.updateExampleUseCase,
    required this.deleteExampleUseCase,
  }) : super(const ExampleInitial()) {
    on<LoadExamplesEvent>(_onLoadExamples);
    on<LoadExampleByIdEvent>(_onLoadExampleById);
    on<CreateExampleEvent>(_onCreateExample);
    on<UpdateExampleEvent>(_onUpdateExample);
    on<DeleteExampleEvent>(_onDeleteExample);
    on<RefreshExamplesEvent>(_onRefreshExamples);
  }

  Future<void> _onLoadExamples(
    LoadExamplesEvent event,
    Emitter<ExampleState> emit,
  ) async {
    emit(const ExampleLoading());
    final result = await getExamplesUseCase();
    result.when(
      success: (examples) => emit(ExamplesLoaded(examples)),
      error: (message) => emit(ExampleError(message)),
    );
  }

  Future<void> _onLoadExampleById(
    LoadExampleByIdEvent event,
    Emitter<ExampleState> emit,
  ) async {
    emit(const ExampleLoading());
    final result = await getExampleByIdUseCase(event.id);
    result.when(
      success: (example) => emit(ExampleLoaded(example)),
      error: (message) => emit(ExampleError(message)),
    );
  }

  Future<void> _onCreateExample(
    CreateExampleEvent event,
    Emitter<ExampleState> emit,
  ) async {
    emit(const ExampleLoading());
    final result = await createExampleUseCase(
      name: event.name,
      description: event.description,
    );
    result.when(
      success: (_) {
        emit(const ExampleSuccess('Example created successfully'));
        add(const LoadExamplesEvent());
      },
      error: (message) => emit(ExampleError(message)),
    );
  }

  Future<void> _onUpdateExample(
    UpdateExampleEvent event,
    Emitter<ExampleState> emit,
  ) async {
    emit(const ExampleLoading());
    final result = await updateExampleUseCase(
      id: event.id,
      name: event.name,
      description: event.description,
    );
    result.when(
      success: (_) {
        emit(const ExampleSuccess('Example updated successfully'));
        add(const LoadExamplesEvent());
      },
      error: (message) => emit(ExampleError(message)),
    );
  }

  Future<void> _onDeleteExample(
    DeleteExampleEvent event,
    Emitter<ExampleState> emit,
  ) async {
    emit(const ExampleLoading());
    final result = await deleteExampleUseCase(event.id);
    result.when(
      success: (_) {
        emit(const ExampleSuccess('Example deleted successfully'));
        add(const LoadExamplesEvent());
      },
      error: (message) => emit(ExampleError(message)),
    );
  }

  Future<void> _onRefreshExamples(
    RefreshExamplesEvent event,
    Emitter<ExampleState> emit,
  ) async {
    final result = await getExamplesUseCase();
    result.when(
      success: (examples) => emit(ExamplesLoaded(examples)),
      error: (message) => emit(ExampleError(message)),
    );
  }
}

