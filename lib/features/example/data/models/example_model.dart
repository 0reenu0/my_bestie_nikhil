import 'package:hive/hive.dart';
import '../../domain/entities/example_entity.dart';

part 'example_model.g.dart';

@HiveType(typeId: 0)
class ExampleModel extends ExampleEntity {
  const ExampleModel({
    required super.id,
    required super.name,
  });

  factory ExampleModel.fromJson(Map<String, dynamic> json) {
    return ExampleModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}


