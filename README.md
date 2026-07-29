# 📝 Notes Management Application

A modern **Flutter Notes Management Application** built with **Firebase** that allows users to securely create, manage, and organize their personal notes.

The application demonstrates real-world Flutter development concepts including **Firebase Authentication, Cloud Firestore CRUD operations, REST API integration, Provider state management, and clean project architecture**.

---

## 📱 App Features

### 🔐 User Authentication

- User Registration
- User Login
- User Logout
- Firebase Authentication integration
- Secure user-based data access

---

### 📝 Notes Management

Users can:

- Create new notes
- View all personal notes
- Edit existing notes
- Delete notes
- View notes in real-time

Each note contains:

- Title
- Description
- Creation date
- User ID

---

### ☁️ Firebase Integration

#### Firebase Authentication

Used for:

- Account creation
- User login
- Session management


#### Cloud Firestore

Used for:

- Storing notes data
- Real-time note updates
- User profile information


#### Firebase Storage

Used for:

- Uploading profile pictures
- Storing user images securely

---

## 🌐 REST API Integration

The application integrates a public REST API to display daily motivational quotes.

API Used:

```
https://dummyjson.com/quotes/random
```

Features:

- Fetch random quotes
- JSON response handling
- API error handling
- Loading indicators

---

# ✨ Bonus Features

✅ Search Notes

- Search notes by title and description


✅ Sort Notes

- Newest first
- Oldest first


✅ Profile Management

- View user information
- Upload profile picture
- Logout functionality


---

# 🛠️ Technologies Used

## Frontend

- Flutter
- Dart
- Material Design


## Backend & Database

- Firebase Authentication
- Cloud Firestore
- Firebase Storage


## State Management

- Provider


## API

- REST API
- HTTP Package


---

# 🏗️ Project Architecture

The project follows a clean and organized folder structure:

```
lib
│
├── core
│   └── theme
│       └── app_theme.dart
│
├── models
│   ├── note_model.dart
│   └── quote_model.dart
│
├── providers
│   ├── auth_provider.dart
│   ├── note_provider.dart
│   └── quote_provider.dart
│
├── services
│   ├── auth_service.dart
│   ├── firestore_service.dart
│   ├── api_service.dart
│   └── profile_service.dart
│
├── screens
│   │
│   ├── auth
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   │
│   ├── home
│   │   └── home_screen.dart
│   │
│   ├── notes
│   │   ├── add_note_screen.dart
│   │   └── edit_note_screen.dart
│   │
│   └── profile
│       └── profile_screen.dart
│
└── widgets
    ├── custom_button.dart
    ├── custom_text_field.dart
    ├── loading_widget.dart
    └── note_card.dart

```

---

# 🔄 Application Flow

```
Splash Screen

      ↓

Login / Register

      ↓

Home Screen

      ↓

Add Note

      ↓

Firestore Database

      ↓

Real-Time Notes Display


Additional:

Profile
Search
Sort
Daily Quote API

```

---

# 📸 Screenshots

| Screen | Preview |
|--------|---------|
| Splash Screen | assets/screenshots/splashscreen.jpeg |
| Login Screen | assets/screenshots/login.jpeg |
| Register Screen | assets/screenshots/register.jpeg |
| Home Screen | assets/screenshots/home1.jpeg |
| Add Note Screen | assets/screenshots/addnote.jpeg |
| Update Note Screen | assets/screenshots/updatenote.jpeg |
| Profile Screen | assets/screenshots/profile.jpeg |
| Authentication | assets/screenshots/auth.jpeg |
| Firestore   | assets/screenshots/firestore.jpeg |

---

# ⚙️ Installation & Setup

## 1. Clone Repository

```bash
git clone https://github.com/yourusername/notes-management-app.git
```

---

## 2. Navigate to Project

```bash
cd notes-management-app
```

---

## 3. Install Dependencies

```bash
flutter pub get
```

---

## 4. Firebase Setup

Create a Firebase project and configure:

- Firebase Authentication
- Cloud Firestore
- Firebase Storage


Add:

```
google-services.json
```

inside:

```
android/app/
```

---

## 5. Run Application

```bash
flutter run
```

---

# 🔒 Firestore Data Structure

```
users

   userId

      name
      email
      profileImage
      createdAt



notes

   noteId

      title
      description
      userId
      createdAt
      updatedAt

```

---

# 🚧 Challenges Solved

### Firebase Authentication Errors

Handled:

- Invalid credentials
- Registration failures
- Login errors


### Firestore Index Issue

Implemented:

- Composite indexes
- Real-time queries


### Flutter UI Issues

Solved:

- Keyboard overflow
- Responsive layouts
- ListView inside Column errors


---

# 🎯 Learning Outcomes

Through this project, I learned:

- Flutter application architecture
- Firebase Authentication
- Cloud Firestore CRUD operations
- Real-time database updates
- REST API integration
- Provider state management
- Error handling
- Responsive UI design


---

# 👨‍💻 Developer

**Muhammad Akash Hasnain**

Computer Science Student

Skills:

- Flutter
- Dart
- Firebase
- REST APIs
- Mobile Application Development


GitHub:

https://github.com/akashmalik-7


LinkedIn:

https://www.linkedin.com/in/aakash-malik07/


---

# 📄 License

This project is created for learning and educational purposes.
