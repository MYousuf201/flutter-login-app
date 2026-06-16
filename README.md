# Flutter Login App - Offline-First with Repository Pattern & MySQL Backend

A Flutter application featuring offline data persistence, repository pattern architecture, optimistic UI updates, and a MySQL-backed REST API backend.

## Branch

**Branch Name**: `feature/offline-cache-and-state-manangement`

## Features

### Offline Data Persistence
- Courses fetched from API are cached locally using Hive
- App loads cached data automatically when offline
- Orange offline banner indicates cached data mode
- Local cache syncs with MySQL database when connectivity is restored

### State Management (Provider)
- Provider + ChangeNotifier for reactive UI
- Separate controllers for each screen (Login, Registration, Dashboard, Courses)
- Loading, success, error, and empty states properly managed
- UI logic fully separated from business logic

### Repository Pattern Architecture
```
UI (Screens)
  ↓
State Management (Controllers / ChangeNotifier)
  ↓
Repository (CourseRepository)
  ↓                        ↓
API Service (ApiService)   Local Storage (LocalStorageService / Hive)
  ↓
MySQL Backend (Node.js + Express)
```

### Optimistic UI Updates
- **Delete**: Course removed from list immediately, API call happens in background
- **Update**: Course updated in UI instantly, API call happens in background
- **Create**: Course appears immediately with temporary ID, replaced with server response
- Automatic rollback if API request fails

### UX Improvements
- Pull-to-refresh on course list
- Search/filter courses by title or body text
- Improved empty states with actionable buttons
- Offline indicator banner
- Better loading indicators

## Architecture

### Project Structure
```
lib/
├── main.dart                          # Entry point, Hive init, MultiProvider
├── models/
│   ├── user.dart                      # User data model
│   └── course.dart                    # Course data model
├── controllers/
│   ├── login_controller.dart          # Authentication logic
│   ├── registration_controller.dart   # Registration logic
│   ├── dashboard_controller.dart      # Dashboard state
│   └── course_controller.dart         # Course CRUD with optimistic updates
├── services/
│   ├── api_service.dart               # HTTP-only API service
│   └── local_storage_service.dart     # Hive local storage service
├── repositories/
│   └── course_repository.dart         # Offline-first data repository
├── screens/
│   ├── login_screen.dart              # Login UI
│   ├── registration_screen.dart       # Registration UI
│   ├── dashboard_screen.dart          # Dashboard UI
│   └── courses_screen.dart            # Courses UI with search & pull-to-refresh
├── utils/
│   └── validators.dart                # Form validation
└── enums/
    └── enums.dart                     # Enum definitions

backend/
├── server.js                          # Express REST API server
├── package.json                       # Node.js dependencies
├── db.sql                             # MySQL schema & seed data
└── .env.example                       # Environment configuration
```

### Data Flow (Offline-First)

```
User Requests Courses
        ↓
CourseController.fetchCourses()
        ↓
CourseRepository.fetchCourses()
        ↓
    Try API (MySQL Backend)
     ┌──────┴──────┐
    SUCCESS        FAILURE
      ↓               ↓
  Save to Hive    Load from Hive
      ↓               ↓
  Return data    Return cached data
      ↓               ↓
  Online Mode    Offline Mode (banner shown)
```

### State Management

Each screen has a dedicated `ChangeNotifier` controller that manages its state:

- **Loading**: `CircularProgressIndicator` displayed during initial fetch
- **Loaded**: Course list rendered with `ListView.builder`
- **Error**: Error message with retry button; falls back to cached data when available
- **Empty**: Friendly message with action button to add first course
- **Search**: Real-time filtering via `filteredCourses` getter

## Tools & Packages

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter` | ^3.11.4 | Application framework |
| `provider` | ^6.0.0 | State management |
| `http` | ^1.2.0 | HTTP client for REST API |
| `hive_flutter` | ^1.1.0 | Local persistent storage |
| `cupertino_icons` | ^1.0.8 | iOS-style icons |

### Backend
| Tool | Version | Purpose |
|------|---------|---------|
| Node.js | 18+ | JavaScript runtime |
| Express | ^4.18.2 | REST API framework |
| mysql2 | ^3.6.0 | MySQL database driver |
| MySQL | 8.0+ | Relational database |

## MySQL Backend Setup

### Prerequisites
- MySQL 8.0+ installed and running
- Node.js 18+ installed

### Setup Steps

1. **Create the database**:
   ```bash
   mysql -u root -p < backend/db.sql
   ```

2. **Configure environment**:
   ```bash
   cd backend
   cp .env.example .env
   # Edit .env with your MySQL credentials
   ```

3. **Install dependencies and start server**:
   ```bash
   cd backend
   npm install
   npm start
   ```
   Server runs on `http://localhost:3000`

4. **Run the Flutter app**:
   ```bash
   flutter run
   ```

### API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/courses` | Fetch all courses |
| GET | `/api/courses/:id` | Fetch a course by ID |
| POST | `/api/courses` | Create a new course |
| PUT | `/api/courses/:id` | Update an existing course |
| DELETE | `/api/courses/:id` | Delete a course |

## Offline-First Approach

1. **Online**: App fetches data from MySQL via Express API, caches response in Hive
2. **Offline**: API call fails → silently falls back to Hive cache → orange banner appears
3. **Reconnection**: Next successful API call refreshes both the UI and the local cache
4. **Optimistic updates**: Mutations update the UI instantly; rollback on API failure

## Screenshots

*(Add screenshots here)*

- Login Screen
- Registration Screen  
- Dashboard Screen
- Courses Screen (online mode)
- Courses Screen (offline mode with cache)
- Courses Screen (search active)
- Courses Screen (empty state with add button)

## Installation

```bash
# Clone repository
git clone <repo-url>
cd flutter-login-app

# Switch to feature branch
git checkout feature/offline-cache-and-state-manangement

# Install Flutter dependencies
flutter pub get

# Setup backend (see MySQL Backend Setup above)

# Run the app
flutter run
```

## Testing

```bash
flutter test
```

## Contributing

1. Branch from `feature/offline-cache-and-state-manangement`
2. Commit changes with clear messages
3. Push to the repository
4. Create a Pull Request

## License

Educational purposes only.
