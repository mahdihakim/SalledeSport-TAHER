# GymFit Pro 💪

A comprehensive gym management application for **Personal Trainers** and **Gym Members**, built with Flutter using Clean Architecture and GetX.

## 🎯 Overview

GymFit Pro is designed for gyms where personal trainers create customized training plans for members. The app provides separate interfaces for trainers and members, enabling efficient communication and progress tracking.

## ✨ Key Features

### For Gym Members:
- ✅ Create detailed personal profile (height, weight, fitness goals, medical conditions)
- 📋 View personalized training plans created by trainer
- 💪 Track workout progress
- 📊 Monitor fitness statistics
- 🎯 Set and achieve fitness goals

### For Personal Trainers:
- 👥 Manage multiple clients
- 📝 Create customized training plans for each member
- 🏋️ Design workout routines with specific exercises
- 📈 Track client progress
- ⚡ Assign exercises with sets, reps, and rest periods

## 🏗️ Architecture

This project implements **Clean Architecture** principles with **GetX** for state management:

- **Domain Layer**: Business entities, use cases, repository interfaces
- **Data Layer**: Models, data sources (remote API & local storage), repository implementations  
- **Presentation Layer**: GetX controllers, pages, widgets

📖 **See [ARCHITECTURE.md](ARCHITECTURE.md) for detailed architecture documentation**

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK (3.9.2 or higher)

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd salledesport
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Generate code (JSON serialization)**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Run the app**
```bash
flutter run
```

## 📦 Tech Stack

- **Framework**: Flutter 3.9.2+
- **State Management**: GetX 4.6.6
- **Architecture**: Clean Architecture
- **HTTP Client**: Dio 5.7.0
- **Local Storage**: GetStorage 2.1.1 & SharedPreferences
- **Functional Programming**: Dartz (Either monad for error handling)

## 🔧 Configuration

Update API base URL in `lib/core/constants/app_constants.dart`:

```dart
static const String baseUrl = 'YOUR_API_URL';
```

## 📱 Project Structure

```
lib/
├── core/              # Shared utilities, constants, errors
├── domain/            # Business logic (entities, repositories, use cases)
├── data/              # Data layer (models, data sources, repo implementations)
└── presentation/      # UI layer (controllers, pages, widgets, bindings)
```

## 🎨 User Roles

### 1. Member (Gym User)
Access to:
- Personal dashboard
- Assigned training plans
- Workout tracking
- Progress statistics
- Profile management

### 2. Trainer (Personal Trainer)
Access to:
- Client management
- Training plan creation
- Workout builder
- Client progress monitoring
- Exercise library

## 🧪 Testing

Run tests:
```bash
flutter test
```

## 📝 Development Commands

```bash
# Install dependencies
flutter pub get

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Watch for changes (auto-generate)
flutter pub run build_runner watch

# Run app
flutter run

# Build APK
flutter build apk

# Build iOS
flutter build ios
```

## 🤝 Contributing

1. Create a new feature branch
2. Follow Clean Architecture principles
3. Write tests for new features
4. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 💡 Next Steps

- [ ] Implement data layer with API integration
- [ ] Build member interface screens
- [ ] Build trainer interface screens
- [ ] Add workout tracking features
- [ ] Implement push notifications
- [ ] Add progress charts and analytics

---

**Built with ❤️ using Flutter & Clean Architecture**
