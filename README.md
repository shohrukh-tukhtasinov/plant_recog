# Plant Scanner - Flutter Application

A modern, clean, and user-friendly Flutter mobile application that identifies plants from images using external APIs.

## Architecture Overview

This app follows **Clean Architecture** principles with the following layers:

### 1. Domain Layer (`lib/domain/`)
- **Entities**: Core business objects (`Plant`)
- **Repositories**: Abstract contracts (`PlantRepository`)
- **Use Cases**: Business logic (not implemented yet)

### 2. Data Layer (`lib/data/`)
- **Models**: Data transfer objects (`PlantModel`)
- **Repositories**: Concrete implementations (`PlantRepositoryImpl`)
- **Data Sources**: API services (`PlantApiService`)

### 3. Presentation Layer (`lib/presentation/`)
- **Providers**: Riverpod state management
- **Screens**: UI screens
- **Widgets**: Reusable UI components

### 4. Core Layer (`lib/core/`)
- **Constants**: App-wide constants
- **Themes**: App theming
- **Utils**: Utility functions

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   ├── themes/
│   └── utils/
├── data/
│   ├── datasources/
│   │   └── plant_api_service.dart
│   ├── models/
│   │   └── plant_model.dart
│   └── repositories/
│       └── plant_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── plant.dart
│   └── repositories/
│       └── plant_repository.dart
├── presentation/
│   ├── providers/
│   │   ├── providers.dart
│   │   ├── plant_provider.dart
│   │   └── image_picker_service.dart
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── home_screen.dart
│   │   ├── scanning_screen.dart
│   │   └── result_screen.dart
│   └── widgets/
└── main.dart
```

## Key Features

### Screens
1. **Splash Screen**: Animated introduction with app logo
2. **Home Screen**: Main interface with scan options
3. **Scanning Screen**: Loading animation during plant identification
4. **Result Screen**: Detailed plant information with map integration

### Functionality
- 📷 Camera integration for real-time plant scanning
- 🖼️ Gallery image selection
- 🌿 Plant identification via external API
- 🗺️ Google Maps integration for distribution visualization
- 🎨 Modern Material 3 design with nature-inspired colors
- 📱 Responsive UI with smooth animations

## Technology Stack

- **Flutter**: Latest stable version
- **State Management**: Riverpod
- **HTTP Client**: Dio with Retrofit
- **Maps**: Google Maps Flutter
- **Image Processing**: Image Picker
- **Fonts**: Google Fonts (Poppins)
- **Architecture**: Clean Architecture + MVVM

## API Integration

The app is designed to work with plant identification APIs. Currently includes:
- **Plant.id API** integration (requires API key)
- **Dummy data** for demonstration purposes
- **Error handling** with user-friendly messages

## Setup Instructions

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate code** (for JSON serialization and API clients):
   ```bash
   flutter packages pub run build_runner build
   ```

3. **Configure API keys**:
   - Update `AppConstants.apiKey` with your Plant.id API key
   - Update `AppConstants.googleMapsApiKey` with your Google Maps API key

4. **Run the app**:
   ```bash
   flutter run
   ```

## UI Design Principles

- **Color Scheme**: Nature-inspired green palette (#4CAF50 primary)
- **Typography**: Poppins font for modern, clean look
- **Animations**: Smooth transitions and loading states
- **Accessibility**: Large touch targets and clear visual hierarchy
- **Material 3**: Latest Material Design components

## Future Enhancements

- [ ] Light/Dark mode support
- [ ] Localization (i18n)
- [ ] Plant history/favorites
- [ ] Offline mode with cached results
- [ ] More detailed plant information
- [ ] Social sharing features
- [ ] Plant care tips integration

## Notes

- The app currently uses dummy data for demonstration
- Replace API keys in `app_constants.dart` for production use
- Ensure proper permissions for camera and storage access
- Test on both iOS and Android for compatibility
