# Agri-Voice - Flutter Application for Women Farmers

## Project Overview

Agri-Voice is a Flutter-based mobile application designed to empower women farmers by providing three core functionalities:

1. **AI-powered plant disease identification** - Scan plants to identify diseases and get treatment advice
2. **Offline-access agricultural tutorials** - Learn farming techniques with downloadable video content
3. **Hyperlocal marketplace** - Buy and sell produce within your cooperative

## Features

### 🌱 AI Plant Scout
- Camera integration for plant photography
- AI-powered disease identification (mock implementation ready for Google Cloud Vertex AI)
- Detailed treatment recommendations
- Confidence scoring and severity assessment

### 📚 Knowledge Hub
- Offline-first video tutorial library
- Categorized learning content (Soil Management, Irrigation, Pest Control, etc.)
- Download functionality for offline access
- Search and filter capabilities

### 🛒 Cooperative Marketplace
- Local produce listings within your cooperative
- Add new products with detailed information
- Search and browse available items
- Contact sellers and reserve products

### 🔐 Authentication & User Management
- Mock authentication system for demo purposes
- User profile management
- Cooperative membership tracking

## Tech Stack

- **Framework**: Flutter (Dart) with null safety
- **State Management**: BLoC (Cubit) pattern
- **Local Storage**: Hive for offline data caching
- **HTTP Client**: Dio for network requests
- **Image Handling**: Image picker and processing
- **Video Playback**: Video player with controls
- **UI**: Material Design with Google Fonts

## Project Structure

```
lib/
├── src/
│   ├── constants/
│   │   ├── colors.dart          # App color scheme
│   │   └── app_constants.dart   # App-wide constants
│   ├── data/
│   │   ├── models/              # Data models
│   │   │   ├── user.dart
│   │   │   ├── plant_diagnosis.dart
│   │   │   ├── tutorial.dart
│   │   │   └── listing.dart
│   │   └── repositories/        # Data access layer
│   │       ├── plant_repository.dart
│   │       ├── tutorial_repository.dart
│   │       └── market_repository.dart
│   ├── business_logic/
│   │   └── cubit/               # State management
│   │       ├── auth_cubit/
│   │       ├── scan_cubit/
│   │       ├── learn_cubit/
│   │       └── market_cubit/
│   └── presentation/
│       ├── screens/             # UI screens
│       │   ├── onboarding/
│       │   ├── auth/
│       │   ├── scan/
│       │   ├── learn/
│       │   └── market/
│       └── widgets/             # Reusable components
└── main.dart                    # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Android SDK / Xcode (for device testing)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd agri-voice
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Demo Credentials

For testing purposes, use these demo credentials:
- **Email**: demo@agri-voice.fr
- **Password**: 123456

Or use the "Démo - Connexion rapide" button for instant access.

## Configuration

### API Integration

The app is currently configured with mock data. To integrate real APIs:

1. **Google Cloud Vertex AI** (Plant Disease Detection):
   - Update `lib/src/data/repositories/plant_repository.dart`
   - Replace mock implementation with actual API calls
   - Add your API credentials

2. **Video Content**:
   - Update tutorial URLs in `lib/src/data/repositories/tutorial_repository.dart`
   - Implement actual video download functionality

3. **Marketplace Backend**:
   - Replace in-memory storage with real database
   - Implement user authentication and authorization

### Environment Variables

Create a `.env` file for sensitive configuration:
```env
GOOGLE_CLOUD_PROJECT_ID=your-project-id
GOOGLE_CLOUD_LOCATION=your-location
API_BASE_URL=your-api-url
```

## Features in Detail

### Plant Disease Detection

The scan feature uses a mock AI service that simulates:
- Image analysis with 3-second delay
- Disease identification with confidence scores
- Treatment recommendations
- Plant type classification

**Ready for Integration**: Replace the mock service in `PlantRepository.analyzeImage()` with Google Cloud Vertex AI calls.

### Offline Tutorials

Tutorials are cached using Hive for offline access:
- Automatic caching on first load
- Download status tracking
- Category-based filtering
- Search functionality

**Ready for Integration**: Implement actual video download and local storage.

### Marketplace

The cooperative marketplace features:
- Product listings with images and descriptions
- Quantity and pricing management
- Location-based filtering
- User profiles and cooperative membership

**Ready for Integration**: Connect to real backend services and implement payment processing.

## Development Notes

### State Management

The app uses BLoC (Cubit) pattern for state management:
- `AuthCubit`: User authentication and profile management
- `ScanCubit`: Plant scanning and analysis
- `LearnCubit`: Tutorial management and offline access
- `MarketCubit`: Marketplace listings and transactions

### Offline Support

- Tutorial metadata is cached using Hive
- User preferences are stored securely
- Mock data provides fallback when offline

### UI/UX Design

- Nature-themed green color scheme
- Responsive design for various screen sizes
- French language interface (as requested)
- Material Design components with custom styling

## Testing

### Unit Tests

Run unit tests:
```bash
flutter test
```

### Integration Tests

Run integration tests:
```bash
flutter test integration_test/
```

### CLI Tests

Run CLI chatbot tests:
```bash
npm run test:cli
```

### Webhook Tests

Test Facebook webhook integration:
```bash
npm run test:webhook
```

## Deployment

### Android

1. Build APK:
   ```bash
   flutter build apk --release
   ```

2. Build App Bundle:
   ```bash
   flutter build appbundle --release
   ```

### iOS

1. Build for device:
   ```bash
   flutter build ios --release
   ```

2. Archive in Xcode for App Store submission

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

## Roadmap

### Phase 1 (Current)
- ✅ Basic app structure and navigation
- ✅ Mock AI plant disease detection
- ✅ Offline tutorial system
- ✅ Cooperative marketplace

### Phase 2 (Next)
- 🔄 Real Google Cloud Vertex AI integration
- 🔄 Video download and offline storage
- 🔄 User authentication backend
- 🔄 Push notifications

### Phase 3 (Future)
- 📱 Multi-language support
- 📱 Advanced analytics and reporting
- 📱 Community features and forums
- 📱 Weather integration and farming tips

---

**Agri-Voice** - Empowering Women Farmers with Technology 🌾✨
