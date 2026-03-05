# Gadget Manager

A modern Flutter application for managing gadgets, built with Clean Architecture.

## Features

- **View Gadgets:** Fetch and display a list of gadgets from a remote API.
- **Create Gadgets:** Add new gadgets with details like name, color, and price.
- **View Details:** See in-depth information about a specific gadget.
- **Delete Gadgets:** Remove gadgets from the system.
- **Clean Architecture:** Ensures separation of concerns (Presentation, Domain, Core, Data).
- **State Management:** Uses Application Bloc (BLoC) for predictable state management.
- **Routing:** Implements robust navigation using GoRouter.
- **Dependency Injection:** Powered by GetIt and Injectable for decoupled code.

## Tech Stack

- **Framework:** Flutter
- **State Management:** `flutter_bloc`
- **Networking:** `dio`
- **Routing:** `go_router`
- **Dependency Injection:** `get_it`

## Getting Started

### Prerequisites

- Flutter SDK (latest version recommended)
- Dart SDK

### Installation

1. Clone the repository:
   ```bash
   git clone <repository_url>
   ```
2. Navigate to the project directory:
   ```bash
   cd gadget_manager
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```

### Running the App

To run the application on a connected device or emulator:
```bash
flutter run
```

## Architecture Overview

The application follows Clean Architecture principles:

- `lib/core`: Contains common utilities, error handling, network interceptors, and configuration.
- `lib/data`: Handles data retrieval and storage (models, data sources, repositories implementations).
- `lib/domain`: Contains business logic and entities (use cases, repositories interfaces).
- `lib/presentation`: Manages the UI and state (pages, widgets, BLoCs).

## Testing

The project is set up for unit testing. To run tests:
```bash
flutter test
```
