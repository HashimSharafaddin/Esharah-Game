# Esharah (إشارة)

<div align="center">

**An Interactive Educational Game App for Learning Arabic Sign Language**

*Teaching Arabic Letters and Numbers to Kids Through Interactive Games and AI-Powered Sign Detection*

[![Flutter](https://img.shields.io/badge/Flutter-3.3.1+-02569B?logo=flutter)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.3.1+-0175C2?logo=dart)](https://dart.dev/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

</div>

---

## 📖 Overview

**Esharah** (إشارة - meaning "sign" in Arabic) is an innovative Flutter-based educational game application designed to help children learn Arabic letters and numbers through sign language. The app combines interactive learning experiences with cutting-edge AI technology to provide real-time sign language gesture recognition, making learning both fun and effective.

### 🎯 Project Goals

- **Educational**: Teach Arabic letters (الحروف) and numbers (الأرقام) to children through sign language
- **Interactive Learning**: Engage kids with visual content, images, and hands-on activities
- **AI-Powered Recognition**: Use MediaPipe and TensorFlow Lite to detect and validate sign language gestures in real-time
- **Progress Tracking**: Monitor learning progress with a local database and star-based grading system
- **Accessibility**: Support Arabic sign language learning for children of all abilities

---

## ✨ Features

### 🎮 Core Features

1. **Learning Stages**
   - Visual presentation of Arabic letters and numbers
   - Sign language demonstrations with images
   - Interactive learning modules with descriptions
   - Star-based progress tracking

2. **Quiz Activities**
   - **Multiple Choice Questions**: Select the correct sign from image options
   - **Text Input Questions**: Type the correct letter or number
   - **Sign Motion Detection**: Use camera to perform signs and get real-time feedback
   - Progressive difficulty levels

3. **Level System**
   - **Level 1**: Arabic Letters (الحروف) - 28 letters organized in stages
   - **Level 2**: Arabic Numbers (الأرقام) - Numbers 0-9
   - Sequential stage unlocking based on progress
   - Visual progress indicators

4. **Sign Language Detection**
   - Real-time hand landmark detection using MediaPipe
   - TensorFlow Lite model for Arabic sign language recognition
   - Live camera feed with gesture validation
   - Confidence-based answer verification (99% threshold)

5. **Data Management**
   - Local SQLite database using Drift
   - Persistent progress tracking
   - User performance analytics
   - Offline-first architecture

6. **User Experience**
   - Beautiful, kid-friendly UI with Arabic fonts (Alexandria, ElMessiri, Marhey)
   - Bilingual support (Arabic/English) with Easy Localization
   - Smooth animations and transitions
   - Showcase views for first-time user guidance
   - Text-to-speech support for pronunciation

---

## 🛠️ Technologies & Techniques

### Frontend Framework
- **Flutter** (SDK >=3.3.1) - Cross-platform mobile development
- **Dart** - Programming language

### State Management & Architecture
- **BLoC Pattern** (`flutter_bloc`) - Predictable state management
- **Dependency Injection** (`get_it`) - Service locator pattern
- **Auto Route** (`auto_route`) - Type-safe routing and navigation
- **Equatable** - Value equality for state objects

### AI & Machine Learning
- **MediaPipe Hand Landmarker** - Real-time hand detection and tracking
  - Detects 21 hand landmarks (x, y, z coordinates)
  - Runs on CPU or GPU delegate
  - Live stream processing mode
- **TensorFlow Lite** (`tflite_flutter`) - On-device ML inference
  - Custom Arabic sign language model (`arabic_sign_language_model.tflite`)
  - Hand landmarker task model (`hand_landmarker.task`)
  - ARM delegate support for optimized performance

### Database
- **Drift** (formerly Moor) - Type-safe SQLite database
  - Code generation for type safety
  - Reactive queries
  - Migration support

### UI/UX Libraries
- **Easy Localization** - Internationalization (Arabic/English)
- **Google Fonts** - Custom typography
- **Flutter SVG** - Vector graphics support
- **Showcase View** - Feature discovery and onboarding
- **Flutter Rating** - Star rating widgets

### Platform Integration
- **Camera** (`camera`) - Camera access for sign detection
- **Permission Handler** - Runtime permission management
- **Flutter TTS** - Text-to-speech functionality
- **Path Provider** - File system access

### Development Tools
- **Build Runner** - Code generation
- **Flutter Gen** - Asset code generation
- **Flutter Lints** - Code quality and linting

---

## 🏗️ Architecture

### Project Structure

```
lib/
├── config/              # App configuration
│   ├── colors.dart      # Color palette
│   ├── constants.dart   # App constants
│   ├── data_list.dart   # Initial data seeding
│   ├── strings.dart     # String resources
│   └── theme/           # Theme configuration
│
├── core/                # Core functionality
│   ├── data/
│   │   ├── db/          # Database schema and setup
│   │   └── entities/    # Data models
│   └── presentation/    # Shared UI components
│
├── features/            # Feature modules
│   ├── gaming/          # Game logic and screens
│   │   ├── bloc/        # Gaming state management
│   │   └── views/       # Game screens
│   │       ├── learning/           # Learning stage screen
│   │       └── playing/            # Quiz screens
│   │           ├── questionsWithOp/    # Multiple choice
│   │           ├── questionWithInput/  # Text input
│   │           └── signMotionScrn/     # Sign detection
│   │
│   ├── levels/          # Level and stage management
│   │   ├── bloc/        # Levels state management
│   │   └── views/       # Level selection screens
│   │
│   ├── main/            # Main screen and splash
│   │   └── presentation/
│   │
│   └── routes/          # Navigation configuration
│
├── injection_container.dart  # Dependency injection setup
└── main.dart            # App entry point
```

### Design Patterns

1. **BLoC Pattern**: Separates business logic from UI
   - Events → States → UI updates
   - Testable and maintainable state management

2. **Repository Pattern**: Data access abstraction
   - Database operations through repositories
   - Easy to swap data sources

3. **Dependency Injection**: Loose coupling
   - Service registration with GetIt
   - Easy testing and mocking

4. **Feature-Based Structure**: Modular organization
   - Each feature is self-contained
   - Scalable architecture

---

## 🤖 Sign Detection Workflow

### How It Works

1. **Hand Detection** (MediaPipe)
   - Camera captures live video feed
   - MediaPipe Hand Landmarker detects hand in frame
   - Extracts 21 hand landmarks (x, y, z coordinates)
   - Processes in real-time using CPU/GPU delegate

2. **Feature Extraction**
   - Hand landmarks are normalized and flattened
   - Creates input tensor: `[1, 63]` (21 landmarks × 3 coordinates)

3. **Sign Recognition** (TensorFlow Lite)
   - Custom Arabic sign language model processes landmarks
   - Outputs probability distribution: `[1, 38]` (38 sign classes)
   - Identifies most likely sign with confidence score

4. **Validation**
   - Confidence threshold: 99%
   - Compares detected sign with expected answer
   - Provides immediate feedback to user
   - Awards stars upon correct detection

### Technical Implementation

**Android Native (Kotlin)**:
- `HandLandmarkerHelper.kt`: MediaPipe integration
- `HandDetectionView.kt`: Camera view with overlay
- `MainActivity.kt`: Platform channel communication

**Flutter (Dart)**:
- `video_camera_screen.dart`: Camera UI and TFLite inference
- `sign_motion_question_Screen.dart`: Question screen with detection

---

## 📱 Screenshots

<p align="center">
  <img src="screenshots/1.jpg" width="280" alt="Splash Screen" />
  <img src="screenshots/2.jpg" width="280" alt="Main Menu" />
  <img src="screenshots/3.jpg" width="280" alt="Level Selection" />
</p>
<p align="center">
  <em>1. Splash Screen · 2. Main Menu · 3. Level Selection</em>
</p>

<p align="center">
  <img src="screenshots/4.jpg" width="280" alt="Stage Selection" />
  <img src="screenshots/5.jpg" width="280" alt="Learning Screen" />
  <img src="screenshots/6.jpg" width="280" alt="Quiz Screen" />
</p>
<p align="center">
  <em>4. Stage Selection · 5. Learning Screen · 6. Quiz Screen</em>
</p>

<p align="center">
  <img src="screenshots/7.jpg" width="280" alt="Text Input Quiz" />
  <img src="screenshots/8.jpg" width="280" alt="Sign Detection" />
  <img src="screenshots/9.jpg" width="280" alt="Success Dialog" />
</p>
<p align="center">
  <em>7. Text Input Quiz · 8. Sign Detection · 9. Success Dialog</em>
</p>

<p align="center">
  <img src="screenshots/10.jpg" width="280" alt="Progress Tracking" />
  <img src="screenshots/11.jpg" width="280" alt="Settings" />
  <img src="screenshots/12.jpg" width="280" alt="Onboarding" />
  <img src="screenshots/13.jpg" width="280" alt="Achievement" />
</p>
<p align="center">
  <em>10. Progress Tracking · 11. Settings · 12. Onboarding · 13. Achievement</em>
</p>

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK**: >=3.3.1
- **Dart SDK**: >=3.3.1
- **Android Studio** / **VS Code** with Flutter extensions
- **Android SDK**: API level 21+ (Android 5.0+)
- **Camera**: Physical device or emulator with camera support

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd sign_lang_game
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code** (for Drift, Auto Route, etc.)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Android Setup

1. Ensure Android SDK is properly configured
2. Grant camera permissions when prompted
3. For best performance, use a physical device (camera required)

### Model Files

The app requires the following model files in `assets/model/`:
- `hand_landmarker.task` - MediaPipe hand landmarker model
- `arabic_sign_language_model.tflite` - Custom Arabic sign language classifier

---

## 🎓 Usage

### For Kids

1. **Start Learning**: Open the app and select a level (Letters or Numbers)
2. **Learn Signs**: Go through learning stages to see letters/numbers with sign language
3. **Practice**: Complete quiz activities to reinforce learning
4. **Show Signs**: Use the camera to perform signs and get real-time feedback
5. **Track Progress**: Earn stars and unlock new stages

### For Developers

- **Add New Content**: Edit `lib/config/data_list.dart` to add new levels/stages
- **Modify Questions**: Update quiz data in `generateQuizList()`
- **Customize UI**: Modify theme files in `lib/config/theme/`
- **Extend Detection**: Train new TFLite models for additional signs

---

## 🔧 Configuration

### Localization

The app supports Arabic (default) and English:
- Translation files: `assets/translations/`
- Default locale: Arabic (ar_EG)
- Fallback locale: Arabic

### Fonts

Custom Arabic fonts included:
- **Alexandria**: Regular, Bold, SemiBold, Light, Thin
- **ElMessiri**: Regular, Bold, SemiBold, Medium, Variable
- **Marhey**: Regular, Bold, SemiBold, Medium, Variable

### Camera Settings

- **Detection Mode**: Live stream
- **Max Hands**: 1
- **Confidence Thresholds**:
  - Hand Detection: 0.5
  - Hand Tracking: 0.5
  - Hand Presence: 0.5
  - Sign Recognition: 0.99

---

## 📊 Performance Considerations

- **Model Optimization**: TFLite models optimized for mobile devices
- **GPU Acceleration**: Optional GPU delegate for faster inference
- **Background Processing**: Hand detection runs on background thread
- **Efficient Rendering**: Optimized UI with Flutter's rendering pipeline
- **Local Storage**: SQLite database for fast data access

---

## 🧪 Testing

Run tests with:
```bash
flutter test
```

Test coverage includes:
- Widget tests for UI components
- BLoC tests for state management
- Database migration tests

---

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 🙏 Acknowledgments

- **MediaPipe** - Hand landmark detection technology
- **TensorFlow Lite** - On-device machine learning framework
- **Flutter Team** - Amazing cross-platform framework
- **Drift** - Type-safe database solution
- **Arabic Sign Language Community** - For inspiration and support

---

## 📧 Contact & Support

For questions, issues, or suggestions:
- Open an issue on GitHub
- Contact the development team

---

## 🔮 Future Enhancements

Potential features for future releases:

- [ ] Additional sign language categories (words, phrases)
- [ ] Multiplayer mode for competitive learning
- [ ] Cloud sync for progress across devices
- [ ] Advanced analytics and learning insights
- [ ] Voice recognition for pronunciation practice
- [ ] Customizable difficulty levels
- [ ] Parent/teacher dashboard
- [ ] Offline video tutorials
- [ ] Social sharing of achievements
- [ ] Accessibility improvements (screen reader support)

---

<div align="center">

**Made with ❤️ for Arabic Sign Language Education**

*Empowering children to learn and communicate through sign language*

</div>
