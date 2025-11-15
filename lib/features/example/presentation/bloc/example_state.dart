import 'package:equatable/equatable.dart';
import '../../domain/entities/example_entity.dart';

/// Base class for example states
abstract class ExampleState extends Equatable {
  const ExampleState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class ExampleInitial extends ExampleState {
  const ExampleInitial();
}

/// Loading state
class ExampleLoading extends ExampleState {
  const ExampleLoading();
}

/// Loaded state untuk list examples
class ExamplesLoaded extends ExampleState {
  final List<ExampleEntity> examples;

  const ExamplesLoaded(this.examples);

  @override
  List<Object?> get props => [examples];
}

/// Loaded state untuk single example
class ExampleLoaded extends ExampleState {
  final ExampleEntity example;

  const ExampleLoaded(this.example);

  @override
  List<Object?> get props => [example];
}

/// Success state (untuk create, update, delete)
class ExampleSuccess extends ExampleState {
  final String message;

  const ExampleSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

/// Error state
class ExampleError extends ExampleState {
  final String message;

  const ExampleError(this.message);

  @override
  List<Object?> get props => [message];
}

