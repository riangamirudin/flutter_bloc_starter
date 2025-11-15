import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/example_entity.dart';

// Uncomment setelah run build_runner:
// part 'example_model.g.dart';

/// Example model - data layer representation
@JsonSerializable()
class ExampleModel extends ExampleEntity {
  const ExampleModel({
    required super.id,
    required super.name,
    super.description,
    required super.createdAt,
  });

  /// Convert from JSON
  /// Run: flutter pub run build_runner build
  factory ExampleModel.fromJson(Map<String, dynamic> json) {
    // Temporary implementation until build_runner generates the code
    return ExampleModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
    // After build_runner: return _$ExampleModelFromJson(json);
  }

  /// Convert to JSON
  /// Run: flutter pub run build_runner build
  Map<String, dynamic> toJson() {
    // Temporary implementation until build_runner generates the code
    return {
      'id': id,
      'name': name,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
    };
    // After build_runner: return _$ExampleModelToJson(this);
  }

  /// Convert from entity
  factory ExampleModel.fromEntity(ExampleEntity entity) {
    return ExampleModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      createdAt: entity.createdAt,
    );
  }
}

