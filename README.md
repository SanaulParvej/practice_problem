# 📝 Modern Todo Application

A beautiful, modern Flutter todo application built with Material Design 3 principles. This app provides a comprehensive task management experience with intuitive UI and smooth animations.

## ✨ Features

### 🎯 Core Functionality
- **Create Todos**: Add new tasks with title, description, priority, and due date
- **Edit Todos**: Modify existing todos with full editing capabilities
- **Delete Todos**: Remove todos with undo functionality
- **Mark Complete**: Toggle todo completion status with visual feedback
- **Persistent Storage**: All data is saved locally using SharedPreferences

### 🔍 Advanced Features
- **Smart Search**: Search todos by title or description
- **Filter Options**: View all, pending, or completed todos
- **Priority System**: Three priority levels (Low, Medium, High) with color coding
- **Due Dates**: Optional due date selection with calendar picker
- **Statistics**: Real-time stats showing total, pending, and completed todos

### 🎨 Modern UI/UX
- **Material Design 3**: Latest Material Design guidelines
- **Dark/Light Theme**: Automatic theme switching based on system preferences
- **Smooth Animations**: FAB animations and smooth transitions
- **Responsive Design**: Optimized for different screen sizes
- **Beautiful Cards**: Modern card-based layout with shadows and rounded corners

## 🏗️ Architecture

### Project Structure
```
lib/
├── main.dart                 # App entry point with theme configuration
├── models/
│   └── todo.dart            # Todo model with Priority enum
├── services/
│   └── todo_service.dart    # Data management and persistence
└── screens/
    ├── todo_list_screen.dart       # Main todo list with search/filter
    └── add_edit_todo_screen.dart   # Create/edit single todo form
```

### Key Components

#### Todo Model (`models/todo.dart`)
- Complete todo data structure
- JSON serialization for persistence
- Priority enum with display names
- CopyWith method for immutable updates

#### TodoService (`services/todo_service.dart`)
- Centralized data management
- SharedPreferences integration
- CRUD operations (Create, Read, Update, Delete)
- Search and filtering functionality
- Statistics calculation

#### TodoListScreen (`screens/todo_list_screen.dart`)
- Main application screen
- Search bar with real-time filtering
- Statistics cards display
- Filter bottom sheet
- Animated FAB
- Swipe-to-delete with undo

#### AddEditTodoScreen (`screens/add_edit_todo_screen.dart`)
- Form validation
- Priority selection with visual indicators
- Date picker integration
- Loading states
- Error handling

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter_application_1
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### Dependencies
- `shared_preferences: ^2.2.2` - Local data persistence
- `cupertino_icons: ^1.0.8` - iOS-style icons

## 📱 Screenshots

The app features:
- Clean, modern interface with Material Design 3
- Intuitive todo cards with priority indicators
- Smooth animations and transitions
- Dark and light theme support
- Search and filter functionality

## 🎨 Design Principles

### Material Design 3
- **Dynamic Color**: Adaptive color schemes
- **Elevation**: Proper shadow and elevation usage
- **Typography**: Consistent text styles and hierarchy
- **Spacing**: 8dp grid system for consistent spacing

### User Experience
- **Accessibility**: Proper contrast ratios and touch targets
- **Performance**: Efficient state management and rendering
- **Feedback**: Visual feedback for all user actions
- **Consistency**: Uniform design patterns throughout

## 🔧 Customization

### Themes
The app supports both light and dark themes with automatic switching. You can customize colors by modifying the `ColorScheme.fromSeed()` parameters in `main.dart`.

### Priority Colors
Priority colors can be customized in the `_buildPriorityChip()` method:
- Low: Green
- Medium: Orange  
- High: Red

### Animations
Animation durations and curves can be adjusted in the `AnimationController` configurations.

## 🧪 Testing

Run the app in different modes:
```bash
# Debug mode
flutter run

# Release mode
flutter run --release

# Profile mode
flutter run --profile
```

## 📦 Build for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design team for the design guidelines
- The Flutter community for inspiration and support

---

**Happy Todo-ing! 🎉**