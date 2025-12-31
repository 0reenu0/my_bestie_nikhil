import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/example_entity.dart';
import '../models/example_model.dart';
import '../../../core/constants/app_constants.dart';

/// Example repository implementation using Hive
class ExampleRepositoryImpl {
  static const String boxName = 'example_box';

  Future<Box<ExampleModel>> get _box async {
    return await Hive.openBox<ExampleModel>(boxName);
  }

  Future<List<ExampleEntity>> getAll() async {
    final box = await _box;
    return box.values.toList();
  }

  Future<void> save(ExampleModel model) async {
    final box = await _box;
    await box.put(model.id, model);
  }

  Future<void> delete(String id) async {
    final box = await _box;
    await box.delete(id);
  }
}


