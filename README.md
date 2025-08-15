# Restaurant Management System (SRMS) - Flutter Frontend

A comprehensive Flutter application for restaurant management with role-based access control, built using Clean Architecture principles.

## 🏗️ Architecture

This project follows **Clean Architecture** with the following layers:

### **Core Layer**

- **Constants**: API endpoints, app-wide constants, user roles
- **Error Handling**: Custom exceptions and failures
- **Network**: HTTP client configuration with Dio
- **Theme**: App-wide theming and styling
- **Utils**: Dependency injection and utility functions

### **Data Layer**

- **Models**: Data transfer objects with JSON serialization
- **Repositories**: Implementation of domain repository interfaces
- **Data Sources**: API service for external data

### **Domain Layer**

- **Entities**: Core business objects
- **Repositories**: Abstract repository interfaces
- **Use Cases**: Business logic implementation

### **Presentation Layer**

- **BLoC**: State management using flutter_bloc
- **Pages**: UI screens
- **Widgets**: Reusable UI components

## 👥 User Roles

The system supports multiple user roles with different access levels:

- **General Manager**: Full system access, reports, staff management
- **Head Chef**: Kitchen operations, menu management, inventory
- **Section Supervisor**: Department-specific operations
- **Controller**: Financial oversight and reporting
- **Customer**: Menu browsing, order placement
- **Warehouse Keeper**: Inventory management
- **Waiter**: Order taking, table management
- **Hall Manager**: Front-of-house operations

## 🚀 Features

### **Authentication**

- JWT-based authentication
- Role-based access control
- Automatic token refresh
- Secure logout

### **Menu Management**

- Browse menu items with categories
- Real-time availability status
- Image support for menu items
- Category filtering

### **Dashboard**

- Role-specific quick actions
- Statistical overview
- User profile management
- Navigation based on permissions

### **Core Functionality**

- Responsive design for mobile devices
- Error handling with user-friendly messages
- Loading states and progress indicators
- Clean and intuitive UI

## 📱 Screens

1. **Splash Screen**: App initialization and authentication check
2. **Login Screen**: User authentication with role-based redirection
3. **Dashboard**: Role-specific home screen with quick actions
4. **Menu Page**: Browse and view menu items with category filters

## 🛠️ Technology Stack

- **Framework**: Flutter 3.8.1+
- **State Management**: flutter_bloc
- **Network**: Dio for HTTP requests
- **Local Storage**: SharedPreferences
- **Authentication**: JWT tokens
- **Architecture**: Clean Architecture
- **Dependency Injection**: get_it

## 📦 Key Dependencies

```yaml
dependencies:
  flutter_bloc: ^8.1.3 # State management
  dio: ^5.4.0 # HTTP client
  get_it: ^7.6.4 # Dependency injection
  shared_preferences: ^2.2.2 # Local storage
  jwt_decoder: ^2.0.1 # JWT token handling
  dartz: ^0.10.1 # Functional programming
  equatable: ^2.0.5 # Value equality
```

## 🚦 Getting Started

### Prerequisites

- Flutter SDK 3.8.1 or higher
- Android SDK (for Android development)
- VS Code or Android Studio

### Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd srms1
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🔧 Configuration

### API Configuration

Update the base URL in `lib/core/constants/api_constants.dart`:

```dart
static const String baseUrl = 'http://your-backend-url:port/api';
```

### App Constants

Modify app-wide constants in `lib/core/constants/app_constants.dart`:

- User roles
- Storage keys
- Pagination settings
- Timeout configurations

## 📊 API Integration

The app is designed to work with a Spring Boot backend. Key API endpoints:

- **Authentication**: `/auth/login`, `/auth/logout`, `/auth/refresh`
- **Menu**: `/menu/items`, `/menu/categories`
- **Users**: `/users/profile`, `/users`
- **Orders**: `/orders`, `/orders/{id}`
- **Tables**: `/tables`, `/tables/{id}/status`
- **Reports**: `/reports/sales`, `/reports/inventory`

## 🧪 Testing

Run tests using:

```bash
flutter test
```

## 📱 Platform Support

- ✅ Android
- 🚧 iOS (not configured yet)
- 🚧 Web (not configured yet)

## 🔄 Future Enhancements

- Order management system
- Real-time notifications
- Inventory tracking
- Table reservation system
- Payment integration
- Kitchen display system
- Reporting and analytics
- Multi-language support

## 📝 Project Structure

```
lib/
├── core/
│   ├── constants/
│   ├── error/
│   ├── network/
│   ├── theme/
│   └── utils/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── presentation/
│   ├── bloc/
│   ├── pages/
│   └── widgets/
└── main.dart
```

## 🤝 Contributing

1. Follow the established architecture patterns
2. Write tests for new features
3. Update documentation for API changes
4. Follow Flutter/Dart style guidelines

## 📄 License

This project is part of a graduation project for Restaurant Management System.

---

**Note**: This is the frontend Flutter application. Make sure your Spring Boot backend is running and accessible at the configured API base URL.
