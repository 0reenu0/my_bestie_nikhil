import 'package:hive_flutter/hive_flutter.dart';

/// Service for initializing and managing Hive database
class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    // Register adapters here when you create them
    // Example: Hive.registerAdapter(YourModelAdapter());
  }

  static Future<void> close() async {
    await Hive.close();
  }
}


