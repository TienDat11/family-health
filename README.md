# glasses

A Flutter application built with clean architecture principles and modern development practices.

## Project Structure

```
lib/
├── application.dart      # Main application widget and theme configuration
├── main.dart            # Application entry point and initialization
├── app_flavor_config.dart # Environment configuration (dev/prod)
├── setup_locator.dart    # Dependency injection setup
├── firebase_options.dart # Firebase configuration
├── core/                # Core functionality and utilities
├── data/                # Data layer
│   ├── models/         # Data models
│   ├── repositories/   # Repository implementations
│   ├── responses/      # API response models
│   ├── requests/       # API request models
│   └── datasources/    # Data sources (local/remote)
├── domain/             # Domain layer
│   ├── entities/       # Business entities
│   ├── repositories/   # Repository interfaces
│   ├── usecases/      # Business logic use cases
│   ├── enums/         # Domain enums
│   └── utils/         # Domain utilities
├── features/           # Feature modules
│   ├── pages/         # Screen implementations
│   ├── widgets/       # Feature-specific widgets
│   ├── common/        # Shared feature components
│   └── enums/         # Feature-specific enums
├── shared/            # Shared utilities and components
├── l10n/              # Localization files
└── generated/         # Generated code (routes, models)
```

## Getting Started

### Prerequisites
- Flutter SDK (>=3.4.4)
- Dart SDK (>=3.4.4)
- Firebase CLI (for Firebase integration)
- Xcode (for iOS development)
- CocoaPods (for iOS dependencies)

### Setup
1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Set up environment files:
   - Copy `.env.example` to `.env` for production
   - Copy `dev.env.example` to `dev.env` for development

### iOS Setup
1. Install CocoaPods if not already installed:
   ```bash
   sudo gem install cocoapods
   ```

2. Install iOS dependencies:
   ```bash
   cd ios
   pod install
   cd ..
   ```

3. Open the iOS project in Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```

4. In Xcode:
   - Select your development team in the Runner target's signing settings
   - Update the Bundle Identifier if needed
   - Ensure you have the latest iOS deployment target set

### Running the App
- Development:
  ```bash
  flutter run --flavor development
  ```
- Production:
  ```bash
  flutter run --flavor production
  ```

### iOS-specific Commands
- Clean iOS build:
  ```bash
  cd ios
  pod deintegrate
  pod cache clean --all
  pod install
  cd ..
  ```

- Run on iOS simulator:
  ```bash
  flutter run -d ios
  ```

- Run on physical iOS device:
  ```bash
  flutter run -d <device-id>
  ```

## Architecture

This project follows Clean Architecture principles with the following layers:

1. **Presentation Layer** (`features/`)
   - Contains UI components
   - Implements BLoC pattern for state management
   - Handles user interactions

2. **Domain Layer** (`domain/`)
   - Contains business logic
   - Defines repository interfaces
   - Implements use cases

3. **Data Layer** (`data/`)
   - Implements repositories
   - Handles data sources
   - Manages API communication

4. **Core Layer** (`core/`)
   - Contains shared utilities
   - Implements common functionality
   - Manages configurations

## Key Features

- Clean Architecture implementation
- BLoC pattern for state management
- Firebase integration
- Multi-language support
- Environment configuration
- Responsive design
- Custom theming
- Route management with auto_route
- Dependency injection with get_it

## Dependencies

Key dependencies include:
- `flutter_bloc`: State management
- `auto_route`: Navigation
- `get_it`: Dependency injection
- `dio`: Network requests
- `shared_preferences`: Local storage
- `firebase_core` & `firebase_messaging`: Firebase integration
- Various UI components (carousel, date picker, etc.)

## Contributing

1. Create a feature branch
2. Make your changes
3. Submit a pull request

## License

This project is proprietary and confidential.
