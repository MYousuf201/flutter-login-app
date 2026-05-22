# Flutter Multi-Screen Authentication with CRUD API Integration

A comprehensive Flutter application featuring user authentication, form validation, and full CRUD operations for course management using RESTful APIs.

## Features

### Authentication & User Management
- User login with form validation
- User registration with comprehensive validation
- Email and password verification
- Secure user session management
- Dashboard with user profile information

### Course Management (CRUD Operations)
- **Create (POST)**: Add new courses via API
- **Read (GET)**: Fetch and display courses from API
- **Update (PUT)**: Edit existing course details
- **Delete (DELETE)**: Remove courses with confirmation
- Real-time UI updates after each operation
- Loading indicators for better UX
- Error handling and user feedback

## Architecture

### Project Structure
```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── user.dart            # User data model
│   └── course.dart          # Course data model
├── controllers/
│   ├── login_controller.dart      # Authentication logic
│   ├── registration_controller.dart # Registration logic
│   ├── dashboard_controller.dart   # Dashboard state
│   └── course_controller.dart      # Course CRUD operations
├── services/
│   └── course_service.dart   # API service layer
├── screens/
│   ├── login_screen.dart
│   ├── registration_screen.dart
│   ├── dashboard_screen.dart
│   └── courses_screen.dart
├── utils/
│   └── validators.dart       # Form validation utilities
└── enums/
    └── enums.dart            # Enumeration definitions
```

### Design Patterns
- **Provider Pattern**: State management using Provider package
- **Service Layer Pattern**: Separation of API logic from UI
- **MVC Architecture**: Clean separation of concerns

## API Integration

### API Used: JSONPlaceholder
[JSONPlaceholder](https://jsonplaceholder.typicode.com/) is a free fake REST API for testing and development purposes.

**API Endpoint**: `https://jsonplaceholder.typicode.com/posts`

### API Operations

#### 1. Fetch Courses (GET)
```
GET https://jsonplaceholder.typicode.com/posts
```
- Retrieves all available courses
- Displays with loading indicator
- Handles errors gracefully

#### 2. Create Course (POST)
```
POST https://jsonplaceholder.typicode.com/posts
```
- Add new course with title and description
- Updates UI immediately after response
- Shows success/error feedback

#### 3. Update Course (PUT)
```
PUT https://jsonplaceholder.typicode.com/posts/{id}
```
- Edit existing course details
- Pre-fills form with current data
- Reflects changes in real-time

#### 4. Delete Course (DELETE)
```
DELETE https://jsonplaceholder.typicode.com/posts/{id}
```
- Delete course with confirmation dialog
- Removes from list after successful response
- Provides user feedback

## Dependencies

- **flutter**: 3.11.4+
- **provider**: ^6.0.0 - State management
- **http**: ^1.2.0 - HTTP client for API calls
- **cupertino_icons**: ^1.0.8 - iOS-style icons

## Installation & Setup

### Prerequisites
- Flutter SDK (3.11.4 or higher)
- Dart SDK
- IDE: Android Studio, VS Code, or Xcode

### Steps
1. Clone the repository:
```bash
git clone https://github.com/your-username/flutter-login-app.git
cd flutter-login-app
```

2. Create and switch to feature branch:
```bash
git checkout -b feature/course-api-integration
```

3. Install dependencies:
```bash
flutter pub get
```

4. Run the application:
```bash
flutter run
```

## Usage

### Running the App
1. **Login Screen**: Enter credentials to authenticate
2. **Registration Screen**: Create a new account
3. **Dashboard**: View user profile and access courses
4. **Courses Screen**: 
   - View all courses
   - Click "+" button to add new course
   - Use menu (⋮) on each course to edit or delete
   - Pull-to-refresh to reload courses

### Testing the CRUD Operations
The app uses real API endpoints. All operations are functional:
- New courses added will appear in the list
- Edited courses update in real-time
- Deleted courses are removed immediately
- Refresh button to reload data from API

## State Management

### Loading States
- **Loading**: Displays spinner while fetching/updating
- **Loaded**: Shows successful data
- **Error**: Displays error message with retry option
- **Initial**: Before any operation

### Error Handling
- Network timeout handling (10-second default)
- HTTP status code validation
- User-friendly error messages
- Retry functionality on failures

## Course Model

```dart
class Course {
  final int id;
  final String title;
  final String body;
  final int userId;
  
  // JSON serialization
  factory Course.fromJson(Map<String, dynamic> json)
  Map<String, dynamic> toJson()
  
  // Utility methods
  Course copyWith({...})
}
```

## Course Service

The `CourseService` class handles all API communication:
- Centralized error handling
- Request timeout management
- JSON serialization/deserialization
- HTTP method wrappers (GET, POST, PUT, DELETE)

## Screenshots

### Feature Branch
- **Branch Name**: `feature/course-api-integration`
- All CRUD operations are implemented in this branch
- Use `git checkout feature/course-api-integration` to switch to this branch

### Key Screens
1. **Login Screen**: User authentication
2. **Dashboard Screen**: User profile and course access
3. **Courses Screen**: 
   - Course list with CRUD operations
   - Add course dialog
   - Edit course dialog
   - Delete confirmation

## Form Validation

The app includes comprehensive validation:
- **Email**: Valid email format
- **Password**: Minimum length and strength
- **Course Title**: Non-empty, reasonable length
- **Course Description**: Non-empty text

## Git Workflow

```bash
# Switch to feature branch
git checkout feature/course-api-integration

# Work on features
git add .
git commit -m "Add/update course CRUD operations"

# Push to repository
git push origin feature/course-api-integration

# Create Pull Request on GitHub
```

## Documentation References

- [Flutter Official Documentation](https://docs.flutter.dev/)
- [Provider Package Documentation](https://pub.dev/packages/provider)
- [HTTP Package Documentation](https://pub.dev/packages/http)
- [JSONPlaceholder API Documentation](https://jsonplaceholder.typicode.com/)
- [Dart HTTP Client](https://dart.dev/guides/libraries/library-tour#httpclient)

## Testing

The app can be tested with:
- Real API calls to JSONPlaceholder
- All CRUD operations functional
- Error scenarios (network errors, invalid data)
- Loading and success states

## Future Enhancements

- Local database caching (Hive/Sqflite)
- Offline synchronization
- Advanced filtering and sorting
- Search functionality
- Pagination for large datasets
- User preferences storage
- Analytics integration

## Known Limitations

- JSONPlaceholder is a demo API (data not persisted)
- No real authentication backend
- Limited to 100 posts by API
- No real-time updates

## Contributing

1. Create a new feature branch from `feature/course-api-integration`
2. Commit your changes with clear messages
3. Push to the repository
4. Create a Pull Request with description

## License

This project is provided for educational purposes.

## Support

For issues or questions:
1. Check existing issues in the repository
2. Create a detailed issue report
3. Include device info, Flutter version, and error messages

---

**Current Branch**: `feature/course-api-integration`
**Last Updated**: May 2024
**Status**: Ready for submission
