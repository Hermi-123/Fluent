# Fluent

A Flutter-based mobile application for course discovery and enrollment, featuring a comprehensive dashboard and detailed course listings.

## Features

- **Dashboard**: Overview with application statistics, recently accessed courses, and personalized recommendations
- **Course Catalog**: Comprehensive listing of available courses with essential details
- **Course Details**: Detailed course information with enrollment capabilities
- **Navigation**: Seamless transitions between application screens
- **Responsive Design**: Mobile-optimized interface using Material Design principles
- **Search Functionality**: Real-time course filtering by title or category

## Getting Started

### Prerequisites

- Flutter SDK (version 3.9.0 or higher)
- Dart SDK
- Development environment (Android Studio or Visual Studio Code with Flutter extensions)
- Android emulator or physical device for testing

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/fluent_app.git
   cd fluent_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Launch the application:
   ```bash
   flutter run
   ```

### Building for Production

To generate a release APK:
```bash
flutter build apk --release
```

The APK will be available at `build/app/outputs/flutter-apk/app-release.apk`

## Technology Stack

- **Flutter**: Cross-platform mobile application framework
- **Dart**: Programming language
- **Google Fonts**: Typography management
- **Material Design 3**: User interface components

## Dependencies

- `google_fonts: ^6.2.1` - Custom font integration
- `http: ^1.2.1` - HTTP client for API communication
- `intl: ^0.19.0` - Internationalization support
- `cupertino_icons: ^1.0.8` - Icon library

## Project Structure

```
lib/
├── main.dart                 # Application entry point
├── models/
│   └── course_model.dart     # Course data model
├── services/
│   └── api_service.dart      # API service layer
└── screens/
    ├── home_screen.dart      # Main dashboard
    ├── courses_screen.dart   # Course listing interface
    └── course_detail_screen.dart # Course detail view
```

## API Integration

The application currently utilizes mock data stored in `api_service.dart`. For production deployment:

1. Modify the `fetchCourses()` method in the `ApiService` class
2. Implement actual HTTP requests using the `http` package
3. Add appropriate error handling and loading states

## Deployment Options

The application supports deployment to:
- Google Play Store (Android)
- Apple App Store (iOS)
- Web platforms
- Firebase App Distribution for testing

## Key Technical Features

- Clean architectural separation
- Hero animations for smooth transitions
- Real-time search and filtering
- Responsive mobile design
- Mock API ready for backend integration

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/feature-name`)
3. Commit your changes (`git commit -m 'Add feature description'`)
4. Push to the branch (`git push origin feature/feature-name`)
5. Open a Pull Request

## License

This project is licensed under the MIT License. See the LICENSE file for details.
