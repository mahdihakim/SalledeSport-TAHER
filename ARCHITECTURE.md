# GymFit Pro - Clean Architecture with GetX

A comprehensive gym management application built with Flutter using **Clean Architecture** principles and **GetX** for state management.

## 🏗️ Architecture Overview

This project follows **Clean Architecture** with clear separation of concerns across three main layers:

```
lib/
├── core/                          # Core utilities and shared code
│   ├── constants/                 # App constants, API endpoints
│   ├── error/                     # Failures and Exceptions
│   ├── network/                   # Network connectivity
│   └── usecases/                  # Base UseCase class
│
├── domain/                        # Business Logic Layer (Entities & Use Cases)
│   ├── entities/                  # Pure Dart business objects
│   │   ├── user.dart             # Member entity
│   │   ├── trainer.dart          # Trainer entity
│   │   ├── exercise.dart         # Exercise entity
│   │   ├── workout.dart          # Workout entity
│   │   └── training_plan.dart    # Training Plan entity
│   │
│   ├── repositories/             # Repository interfaces (contracts)
│   │   ├── auth_repository.dart
│   │   ├── user_repository.dart
│   │   ├── trainer_repository.dart
│   │   ├── training_plan_repository.dart
│   │   └── workout_repository.dart
│   │
│   └── usecases/                 # Business logic use cases
│       ├── auth/
│       │   ├── login.dart
│       │   ├── register_member.dart
│       │   └── logout.dart
│       ├── user/
│       │   ├── get_user_profile.dart
│       │   └── complete_profile_setup.dart
│       ├── trainer/
│       │   └── get_trainer_clients.dart
│       └── training_plan/
│           ├── create_training_plan.dart
│           └── get_user_training_plans.dart
│
├── data/                          # Data Layer (Implementation)
│   ├── models/                    # Data models (JSON serializable)
│   │   ├── user_model.dart       # Extends User entity
│   │   ├── trainer_model.dart    # Extends Trainer entity
│   │   └── ...
│   │
│   ├── datasources/              # Data sources
│   │   ├── remote/               # API calls
│   │   │   ├── auth_remote_datasource.dart
│   │   │   ├── user_remote_datasource.dart
│   │   │   └── ...
│   │   └── local/                # Local storage
│   │       └── local_datasource.dart
│   │
│   └── repositories/             # Repository implementations
│       ├── auth_repository_impl.dart
│       ├── user_repository_impl.dart
│       └── ...
│
└── presentation/                  # UI Layer (GetX)
    ├── controllers/              # GetX Controllers
    │   ├── auth_controller.dart
    │   ├── member_controller.dart
    │   └── trainer_controller.dart
    │
    ├── pages/                    # Screens/Pages
    │   ├── auth/
    │   │   ├── login_page.dart
    │   │   └── register_page.dart
    │   ├── member/               # Member interface
    │   │   ├── member_home_page.dart
    │   │   ├── profile_setup_page.dart
    │   │   └── training_plan_page.dart
    │   └── trainer/              # Trainer interface
    │       ├── trainer_home_page.dart
    │       ├── clients_page.dart
    │       └── create_plan_page.dart
    │
    ├── widgets/                  # Reusable widgets
    └── bindings/                 # GetX dependency injection
        ├── initial_binding.dart
        ├── auth_binding.dart
        ├── member_binding.dart
        └── trainer_binding.dart
```

## 🎯 Key Features

### Two User Roles:
1. **Gym Members (Users)**
   - Create and complete personal profile
   - Input personal data (height, weight, fitness goals, medical conditions)
   - View assigned training plans from trainer
   - Track workout progress
   - View exercise instructions

2. **Personal Trainers**
   - Manage clients
   - Create personalized training plans for each client
   - Design custom workouts
   - Track client progress
   - Assign exercises with sets/reps

## 📦 Dependencies

```yaml
dependencies:
  # State Management & Routing
  get: ^4.6.6
  
  # HTTP & API
  http: ^1.2.2
  dio: ^5.7.0
  
  # Local Storage
  shared_preferences: ^2.3.2
  get_storage: ^2.1.1
  
  # Functional Programming
  dartz: ^0.10.1
  
  # Utilities
  equatable: ^2.0.7
  connectivity_plus: ^6.1.0
  json_annotation: ^4.9.0
  intl: ^0.19.0

dev_dependencies:
  build_runner: ^2.4.13
  json_serializable: ^6.8.0
```

## 🚀 Getting Started

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Generate Code (for JSON serialization)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Run the App
```bash
flutter run
```

## 🏛️ Clean Architecture Layers

### 1. Domain Layer (Business Logic)
- **Pure Dart** - No Flutter dependencies
- **Entities**: Core business objects (User, Trainer, TrainingPlan, etc.)
- **Repository Interfaces**: Contracts that define what data operations are needed
- **Use Cases**: Single-responsibility classes that execute business logic

**Example**: `Login` use case
```dart
class Login implements UseCase<User, LoginParams> {
  final AuthRepository repository;

  @override
  Future<Either<Failure, User>> call(LoginParams params) async {
    return await repository.login(
      email: params.email,
      password: params.password,
    );
  }
}
```

### 2. Data Layer (Implementation)
- **Models**: Data transfer objects (DTOs) with JSON serialization
- **Data Sources**: 
  - **Remote**: API calls using Dio/HTTP
  - **Local**: SharedPreferences, GetStorage
- **Repository Implementations**: Concrete implementations of domain repositories

**Flow**: Remote API → Model → Entity → Use Case → Controller

### 3. Presentation Layer (UI)
- **GetX Controllers**: Manage state and business logic calls
- **Pages**: Flutter screens/pages
- **Widgets**: Reusable UI components
- **Bindings**: Dependency injection setup

**GetX Benefits**:
- Simple state management with `.obs` and `Obx()`
- Built-in routing
- Dependency injection
- Minimal boilerplate

## 🔄 Data Flow Example

### Member Registration Flow:
```
1. User fills registration form
2. RegisterPage calls AuthController.registerMember()
3. AuthController calls RegisterMember use case
4. RegisterMember use case calls AuthRepository.registerMember()
5. AuthRepositoryImpl calls AuthRemoteDataSource
6. API response → UserModel → User entity
7. Result returned through layers (Either<Failure, User>)
8. Controller updates UI state
9. Navigate to profile setup page
```

## 🎨 User Interfaces

### Member Interface Pages:
- Login/Register
- Profile Setup (personal data input)
- Dashboard (view training plan, progress)
- Training Plan Details
- Workout Details
- Exercise Instructions

### Trainer Interface Pages:
- Dashboard (client overview)
- Clients List
- Create Training Plan
- Workout Builder
- Client Profile View
- Progress Tracking

## 🔐 Authentication & Authorization

- Role-based access control (Member vs Trainer)
- JWT token authentication
- Secure local storage
- Automatic token refresh
- Role-based routing

## 📱 Next Steps

1. **Implement Data Layer** - Create models and data sources
2. **Setup GetX Bindings** - Configure dependency injection
3. **Build UI** - Create pages for both roles
4. **Implement Controllers** - Connect UI to business logic
5. **Add API Integration** - Connect to backend
6. **Testing** - Unit tests for use cases and integration tests

## 🧪 Testing Strategy

- **Unit Tests**: Use cases and entities
- **Widget Tests**: UI components
- **Integration Tests**: Full flow testing
- **Repository Tests**: Mock data sources

## 📝 Code Generation Commands

```bash
# Watch for changes and auto-generate
flutter pub run build_runner watch

# One-time generation
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🤝 Contributing

When adding new features:
1. Start with **Domain Layer** (entity, repository interface, use case)
2. Move to **Data Layer** (model, data source, repository implementation)
3. Finally **Presentation Layer** (controller, page, widgets)

This ensures business logic is independent of implementation details.

---

**Built with ❤️ using Flutter & Clean Architecture**
