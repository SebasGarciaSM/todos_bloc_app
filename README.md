# Todos BLoC App

## Project Overview

**Todos BLoC App** is a Flutter application designed to fetch and display a list of todos from an external API. The project demonstrates best practices in mobile application architecture by implementing **Clean Architecture** combined with the **BLoC (Business Logic Component) pattern** for efficient state management.

The application provides a simple yet powerful example of how to structure a Flutter project for scalability, testability, and maintainability.

## Key Features

- Fetch todos from a remote API
- Display todos in an interactive list
- Loading and error state management
- Clean separation of concerns
- Reactive programming with BLoC pattern
- Dependency injection for loose coupling

## Dependencies

The project uses the following key dependencies:

### Production Dependencies

- **flutter_bloc (^9.1.1)**
  - State management library for Flutter
  - Provides BLoC pattern implementation
  - Handles events and state transitions efficiently
  - Makes testing easier with predictable state changes

- **dio (^5.9.1)**
  - HTTP client for making network requests
  - Built on top of the native HTTP client
  - Supports interceptors for advanced networking
  - Provides better error handling and response management

### Development Dependencies

- **flutter_test** - Testing framework for Flutter
- **flutter_lints** - Lint rules for Flutter

## Clean Architecture

This project follows the **Clean Architecture** principles proposed by Robert C. Martin. The architecture divides the application into three main layers:

### 1. **Presentation Layer** (`lib/presentation/`)

This layer is responsible for the UI and user interaction.

**Components:**
- **Screens** - UI pages and widgets
- **BLoC** - Business logic components that manage state
- **Events** - User actions and requests
- **State** - Represents different states of the screen

**Key Responsibilities:**
- Display data to the user
- Handle user interactions
- Listen to state changes from the BLoC
- Dispatch events to the BLoC

### 2. **Domain Layer** (`lib/domain/`)

This is the innermost layer containing business logic rules.

**Components:**
- **Entities** - Core business objects (e.g., `TodoEntity`)
- **Repositories** - Abstract interfaces that define data access contracts

**Key Responsibilities:**
- Define what the application should do (business rules)
- Provide repository interfaces (contracts) for data access
- Remain independent of implementation details

### 3. **Data Layer** (`lib/data/`)

This layer handles data management and external communication.

**Components:**
- **Models** - Data transfer objects that map to/from API responses
- **Repositories Implementation** - Concrete implementations of repository interfaces
- **Client** - HTTP client for API communication

**Key Responsibilities:**
- Fetch data from remote sources (APIs)
- Map between API responses and domain entities
- Handle data persistence (local storage, caching)
- Implement error handling and retry logic

## Architecture Flow Diagram

```
USER INTERACTION
       ↓
   [Presentation Layer]
   - HomeScreen displays UI
   - Dispatches LoadTodosEvent to TodosBloc
       ↓
   [BLoC - Business Logic]
   - TodosBloc receives event
   - Calls repository.getTodos()
   - Emits different states (Loading, Success, Error)
       ↓
   [Domain Layer]
   - TodosRepository interface defines contracts
       ↓
   [Data Layer]
   - TodosRepositoryImpl implements the interface
   - Uses Dio client to fetch data from API
   - Maps API response to TodoEntity objects
       ↓
   [Response back to BLoC]
   - BLoC emits Success state with data
       ↓
   [UI Updates]
   - HomeScreen rebuilds and displays the todos list
```

## Data Flow Pattern

### 1. **Event-Driven Approach**
The BLoC pattern uses an event-driven approach where user actions trigger events:

```
User Action → Event → BLoC → State → UI Update
```

### 2. **State Management**
The application uses sealed classes to represent different states:

```dart
sealed class TodosState {}

class TodosInitial extends TodosState {}     // Initial state
class TodosLoading extends TodosState {}     // Loading state
class TodosSuccess extends TodosState { ... } // Success with data
class TodosError extends TodosState { ... }  // Error state
```

### 3. **Repository Pattern**
The Repository Pattern abstracts data access logic:

- **Domain Layer** defines the interface: `TodosRepository`
- **Data Layer** implements the interface: `TodosRepositoryImpl`
- This separation allows easy testing and switching implementations

### 4. **Dependency Injection**
Dependencies are injected in `main.dart`:

```dart
RepositoryProvider<TodosRepository>(
  create: (_) => TodosRepositoryImpl(DioClient.instance),
  child: BlocProvider<TodosBloc>(
    create: (context) => TodosBloc(context.read<TodosRepository>()),
    child: const MainApp(),
  ),
)
```

This ensures:
- Loose coupling between components
- Easy testing with mock implementations
- Centralized dependency management

## Project Structure

```
lib/
├── main.dart                          # Application entry point
├── presentation/
│   ├── bloc/
│   │   ├── todos_bloc.dart           # BLoC logic
│   │   ├── todos_events.dart         # Events
│   │   └── todos_state.dart          # States
│   └── screens/
│       └── home_screen.dart          # Home screen UI
├── domain/
│   ├── entities/
│   │   └── todo_entity.dart          # Business entity
│   └── repositories/
│       └── todos_repository.dart     # Repository interface
└── data/
    ├── client/
    │   └── dio_client.dart           # HTTP client
    ├── models/
    │   └── todo.dart                 # Data model
    └── repositories_impl/
        └── todos_repository_impl.dart # Repository implementation
```

## How It Works

### Step-by-Step Flow:

1. **User clicks "Fetch data" button** on the HomeScreen
2. **LoadTodosEvent is dispatched** to TodosBloc
3. **TodosBloc receives the event** and:
   - Emits `TodosLoading()` state
   - Calls `repository.getTodos()`
   - On success: emits `TodosSuccess(data)`
   - On error: emits `TodosError(message)`
4. **HomeScreen listens to state changes** via `BlocBuilder`
5. **UI updates** based on the current state:
   - Loading → shows CircularProgressIndicator
   - Success → displays list of todos
   - Error → shows error message

## Benefits of This Architecture

✅ **Testability** - Each layer can be tested independently
✅ **Maintainability** - Clear separation of concerns
✅ **Scalability** - Easy to add new features and layers
✅ **Flexibility** - Easy to swap implementations
✅ **Reusability** - Domain logic is independent of frameworks
✅ **Predictability** - BLoC pattern provides clear state management

## Getting Started

### Prerequisites
- Flutter SDK (3.10.8 or higher)
- Dart SDK

### Installation

1. Clone the repository
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to launch the app

```bash
flutter pub get
flutter run
```

## Testing the Application

The architecture makes unit testing straightforward:

```dart
// Test the repository
test('getTodos returns list of todos', () async {
  final repository = TodosRepositoryImpl(mockDioClient);
  final todos = await repository.getTodos();
  expect(todos, isA<List<TodoEntity>>());
});

// Test the BLoC
blocTest<TodosBloc, TodosState>(
  'emits [TodosLoading, TodosSuccess] when LoadTodosEvent is added',
  build: () => TodosBloc(mockRepository),
  act: (bloc) => bloc.add(LoadTodosEvent()),
  expect: () => [
    isA<TodosLoading>(),
    isA<TodosSuccess>(),
  ],
);
```

## Conclusion

Todos BLoC App is an excellent reference implementation for building scalable Flutter applications using Clean Architecture and the BLoC pattern. It demonstrates how to properly structure a project for long-term maintainability and team collaboration.

For more information on the patterns used:
- [Clean Architecture by Robert C. Martin](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [BLoC Pattern Documentation](https://bloclibrary.dev/)
- [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)
