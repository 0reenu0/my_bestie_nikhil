# My Bestie Nikhil

A Flutter project built with clean architecture, Riverpod for state management, Hive for local database, and go_router for navigation.

## Project Structure

```
lib/
├── core/                 # Core functionality shared across features
│   ├── constants/        # App-wide constants
│   ├── database/         # Hive database setup
│   ├── providers/        # Root providers
│   └── router/          # Navigation configuration
├── features/             # Feature modules (clean architecture)
│   └── example/          # Example feature structure
│       ├── data/         # Data layer (repositories, models, data sources)
│       ├── domain/       # Domain layer (entities, use cases, repository interfaces)
│       └── presentation/ # Presentation layer (providers, pages, widgets)
└── ui/                   # Shared UI components
    └── widgets/          # Reusable widgets
```

## Getting Started

1. Install dependencies:
```bash
flutter pub get
```

2. Generate code (for Hive adapters and Riverpod code generation):
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. Run the app:
```bash
flutter run
```

## Architecture

This project follows **Clean Architecture** principles:

- **Features**: Each feature is self-contained with its own data, domain, and presentation layers
- **Core**: Shared utilities, constants, and configurations
- **UI**: Reusable UI components shared across features

## State Management

Using **Riverpod** for state management. Providers are organized within each feature's presentation layer.

## Local Database

Using **Hive** for local storage. Models should extend HiveObject and use `@HiveType` annotations. Don't forget to:
1. Register adapters in `lib/core/database/hive_service.dart`
2. Run code generation: `flutter pub run build_runner build`

## Navigation

Using **go_router** for navigation. Routes are configured in `lib/core/router/app_router.dart`.

## Adding a New Feature

1. Create a new folder under `lib/features/`
2. Follow the structure: `data/`, `domain/`, `presentation/`
3. Add routes in `lib/core/router/app_router.dart`
4. Register Hive adapters if needed in `lib/core/database/hive_service.dart`
