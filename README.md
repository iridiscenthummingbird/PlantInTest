# PlantInTest

## About This App

This app is a test task for PlantIn and demonstrates:
- Login
- Photo grid
- Adding images with ImagePicker
- Clean architecture with dependency injection using GetIt and Injectable
- State management using Provider
- Navigation with GoRouter
- Network requests with Dio


## Installation

1. Install dependencies:
```bash
flutter pub get
```

2. Generate dependency injection code:
```bash
dart run build_runner build --delete-conflicting-outputs
```

## Running the App

```bash
flutter run
```

## Project Structure

```
lib/
├── core/
│   ├── injector/        # Dependency injection setup
│   └── router/          # App routing configuration
├── models/              # Data models
├── presentation/
│   └── modules/         # App screens (login, main)
├── repositories/        # Data repositories
├── services/            # Business logic services
└── main.dart           # App entry point
```

## Key Dependencies

- **get_it** & **injectable**: Dependency injection
- **go_router**: Declarative routing
- **provider**: State management
- **dio**: HTTP client
- **shared_preferences**: Local storage
- **image_picker**: Camera and gallery access
- **cached_network_image**: Image caching
