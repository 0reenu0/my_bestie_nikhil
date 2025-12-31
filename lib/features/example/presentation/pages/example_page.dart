import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/example_provider.dart';
import '../../../../ui/widgets/loading_widget.dart';
import '../../../../ui/widgets/error_widget.dart';

/// Example page demonstrating Riverpod usage
class ExamplePage extends ConsumerWidget {
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exampleListAsync = ref.watch(exampleListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Example Page'),
      ),
      body: exampleListAsync.when(
        data: (examples) => ListView.builder(
          itemCount: examples.length,
          itemBuilder: (context, index) {
            final example = examples[index];
            return ListTile(
              title: Text(example.name),
              subtitle: Text('ID: ${example.id}'),
            );
          },
        ),
        loading: () => const LoadingWidget(),
        error: (error, stack) => AppErrorWidget(
          message: error.toString(),
          onRetry: () => ref.invalidate(exampleListProvider),
        ),
      ),
    );
  }
}


