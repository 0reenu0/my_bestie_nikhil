import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/example_repository_impl.dart';
import '../../domain/entities/example_entity.dart';

/// Example provider using Riverpod
final exampleRepositoryProvider = Provider<ExampleRepositoryImpl>((ref) {
  return ExampleRepositoryImpl();
});

final exampleListProvider = FutureProvider<List<ExampleEntity>>((ref) async {
  final repository = ref.watch(exampleRepositoryProvider);
  return await repository.getAll();
});


