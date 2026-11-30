# 📚 Biblioteca Mobile App

<p align="center">
  <strong>Discover books. Build your library. Track your reading journey.</strong>
  <br />
  Kitap keşfetme ve kişisel okuma takibini tek bir deneyimde buluşturan Flutter uygulaması.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Framework-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-Language-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Firebase-Backend-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" />
  <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-8A2BE2?style=for-the-badge" />
</p>

---

## ✨ About Biblioteca

**Biblioteca** is a Flutter-based book discovery and personal reading tracker, developed as a Goodreads-inspired redesign case study.

The application brings together book discovery, detailed book and author information, personalized reading shelves, and reading progress tracking in a clean and intuitive experience.

Book catalog data is provided by **Open Library**, while user authentication and personal library data are managed through **Firebase**.

The main goal is to create a practical reading companion where users can discover new books, organize their reading lists, and keep track of their reading habits.

## 🎯 Key Features

| Feature | Description |
| --- | --- |
| 🔐 Authentication | Email/password registration, login, and password reset |
| 🔎 Book Discovery | Explore trending books and topic-based collections |
| 📖 Book Search | Search books by title and author with debouncing and pagination |
| ✍️ Author Details | Explore author biographies, photos, and published works |
| 📚 Personal Library | Organize books into customizable reading shelves |
| 📊 Reading Progress | Track reading progress by page or percentage |
| ⭐ Ratings & Notes | Rate books and save private personal notes |
| 🎯 Annual Reading Goal | Set yearly reading targets and monitor progress |
| 👤 User Profile | Manage profile information, avatar, and reading statistics |

## 🏛️ Architecture

Biblioteca follows a combination of **Feature-First organization** and **Clean Architecture** principles.

Each feature is separated into three main layers to keep responsibilities clear, improve maintainability, and support independent development.

```text
lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── di/
│   ├── router/
│   ├── theme/
│   ├── common/
│   └── features/
│       ├── auth/
│       ├── author_detail/
│       ├── book_detail/
│       ├── explore/
│       ├── home/
│       ├── library/
│       ├── main/
│       ├── onboarding/
│       ├── profile/
│       ├── review/
│       └── settings/
└── core/
    ├── constants/
    ├── errors/
    ├── models/
    ├── services/
    ├── utils/
    └── widgets/
```

### Layer Responsibilities

- **Presentation:** Pages, reusable widgets, Cubits, and UI states.
- **Domain:** Business models and repository contracts, independent of external services.
- **Data:** Data sources, DTOs, serialization, and repository implementations.

### Application Flow

```text
Presentation
     |
     v
Domain Repository Interface
     ^
     |
Data Repository Implementation
     |
     v
Data Source
     |
     v
Open Library / Firebase / Local Cache
```

UI components do not communicate directly with Dio or Firestore. Data access is handled through repositories and data sources.

## ⚙️ Technologies

### Core Technologies

| Technology | Purpose |
| --- | --- |
| Flutter & Dart | Cross-platform application development |
| flutter_bloc | State management with Cubit |
| GetIt | Dependency injection |
| GoRouter | Navigation and routing |
| Dio | HTTP requests and API communication |
| Firebase Authentication | User authentication |
| Cloud Firestore | User profiles and personal library data |
| Hive CE | Local API response caching |
| SharedPreferences | Local user preferences |
| Cached Network Image | Image loading and caching |
| Freezed | Immutable models and state generation |
| JSON Serializable | JSON serialization |
| Lottie | Onboarding animations |

### Development & Testing Tools

- `build_runner`
- `freezed`
- `json_serializable`
- `flutter_lints`
- `flutter_test`
- `bloc_test`
- `mocktail`

## 🔄 Data Management & Optimization

Biblioteca includes several mechanisms to improve data handling and application responsiveness:

- **Search Debouncing:** Search requests are triggered after a 400 ms delay.
- **Request Cancellation:** Previous Dio requests are cancelled when a new search query is submitted.
- **Local Caching:** Open Library responses are cached locally using Hive CE.
- **Offline Fallback:** Cached data can be displayed when network requests fail.
- **Repository Pattern:** Data sources and business logic are separated through repository contracts.
- **Error Handling:** Errors are mapped into Failure types and returned through a Result structure.

## 🌐 API & Backend Services

| Service | Usage |
| --- | --- |
| [Open Library](https://openlibrary.org/) | Book catalog, search results, and author information |
| [Firebase Authentication](https://firebase.google.com/products/auth) | User registration, login, and session management |
| [Cloud Firestore](https://firebase.google.com/products/firestore) | User-specific reading shelves, ratings, and notes |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Xcode
- A configured Firebase project

### Installation

1. Clone the repository:

```bash
git clone https://github.com/iremturen/biblioteca_app.git
```

2. Navigate to the project directory:

```bash
cd biblioteca_app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Configure Firebase for your platform using FlutterFire CLI.

5. Run the application:

```bash
flutter run
```

### Build APK

```bash
flutter build apk --release
```

## 🧪 Testing & Code Quality

Run the test suite:

```bash
flutter test
```

Run static analysis:

```bash
flutter analyze
```

Run a specific test:

```bash
flutter test test/app/features/auth/presentation/cubit/sign_in_cubit_test.dart
```

## 💡 Project Goals

Biblioteca was developed to explore how a real-world Flutter application can combine modern UI development, structured architecture, external APIs, cloud services, and local persistence.

The project focuses on:

- Writing maintainable and scalable Flutter code.
- Applying Clean Architecture and feature-first organization.
- Managing application state with Cubit.
- Implementing dependency injection.
- Integrating REST APIs and Firebase services.
- Improving data handling through caching and request optimization.
- Building a consistent and user-friendly interface.

---

<p align="center">
  <strong>📖 Every book has a story. Every reader has a journey.</strong>
  <br />
  <sub>Built with Flutter & 💜</sub>
</p>
