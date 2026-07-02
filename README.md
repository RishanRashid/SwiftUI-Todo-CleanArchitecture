# 📋 SwiftUI To-Do App

A modern To-Do application built using **SwiftUI**, **Clean Architecture**, and **Firebase Firestore**. The project demonstrates scalable iOS development practices including Repository Pattern, Dependency Injection, Swift Concurrency, and a clear separation of concerns.

---

# ✨ Features

- ✅ View all To-Do items
- ➕ Create new tasks
- ✏️ Edit existing tasks
- 🗑️ Delete tasks with confirmation
- ✔️ Mark tasks as Completed / Pending
- 🔄 Pull to Refresh
- 📭 Empty State UI
- ⚠️ Input Validation
- ☁️ Firebase Firestore Integration
- 🚀 Swift Concurrency (async/await)
- 🏗️ Clean Architecture

---

# 🏛 Architecture

The application follows **Clean Architecture** to ensure maintainability, scalability, and testability.

```
Presentation
│
├── Views
├── ViewModels
│
Domain
│
├── Entities
├── Repository Protocols
├── Use Cases
│
Data
│
├── Repository Implementation
├── Firebase Services
├── DTO / Models
│
Core
│
├── Dependency Injection
├── Utilities
└── Constants
```

### Layers

### Presentation
Responsible for displaying UI and handling user interactions using SwiftUI.

### Domain
Contains business logic, entities, repository protocols, and use cases. This layer has no dependency on Firebase or UI.

### Data
Responsible for communicating with Firebase Firestore and converting data into domain models.

### Core
Contains dependency injection, utilities, constants, and shared components.

---

# 🔥 Firebase Integration

The application uses **Firebase Firestore** as the backend database.

Each To-Do item is stored as a Firestore document.

Example document:

```json
{
  "title": "Buy groceries",
  "description": "Milk, Bread, Eggs",
  "createdDate": "Timestamp",
  "isCompleted": false
}
```

All CRUD operations are performed asynchronously using **Swift Concurrency**.

---

# 📁 Project Structure

```
TodoApp
│
├── Presentation
│   ├── Views
│   ├── ViewModels
│
├── Domain
│   ├── Entities
│   ├── Repositories
│   ├── UseCases
│
├── Data
│   ├── Firebase
│   ├── Repository
│   ├── Models
│
├── Core
│   ├── DependencyContainer
│   ├── Utilities
│
├── Resources
│
└── App
```

---

# 🚀 Technologies Used

- Swift 6
- SwiftUI
- Firebase Firestore
- Swift Concurrency (async/await)
- Clean Architecture
- Repository Pattern
- Dependency Injection
- MVVM
- Xcode 16+
- iOS 17+

---

# ⚙️ Setup Instructions

## 1. Clone Repository

```bash
git clone https://github.com/<your-username>/TodoApp.git
```

---

## 2. Open Project

Open the project using Xcode.

---

## 3. Firebase Setup

### Create Firebase Project

1. Go to https://console.firebase.google.com
2. Create a new Firebase project.
3. Add an iOS application.
4. Download **GoogleService-Info.plist**.
5. Add it to the Xcode project.
6. Enable **Cloud Firestore** from the Firebase Console.

---

## 4. Install Dependencies

If using Swift Package Manager, packages will resolve automatically when opening the project.

---

## 5. Run

Select an iOS Simulator or physical device and run the application.

---

# 📲 Screens

- Home
- Add Task
- Edit Task
- Delete Confirmation
- Empty State

---

# 🔄 CRUD Flow

### Create

User enters task details and saves them to Firestore.

### Read

Tasks are fetched from Firestore and displayed in a SwiftUI List.

### Update

Users can edit title, description, and completion status.

### Delete

Swipe-to-delete with confirmation removes the document from Firestore.

---

# ✅ Validation

- Title is mandatory.
- Empty titles are rejected with a user-friendly validation message.

---

# ⚠ Error Handling

The application gracefully handles:

- Network failures
- Firebase exceptions
- Validation errors
- Empty states

User-friendly alerts are displayed whenever an operation fails.

---

# 💡 Design Principles

- Single Responsibility Principle
- Dependency Inversion
- Separation of Concerns
- Protocol-Oriented Programming
- Unidirectional Data Flow
- Single Source of Truth

---

# 📈 Future Improvements

- User Authentication
- Offline Caching
- Search & Filter
- Due Dates
- Notifications
- Unit Tests
- Dark Mode Enhancements

---

# 👨‍💻 Developed By

**Rishan Rashid**

SwiftUI • iOS Development • Clean Architecture • Firebase Firestore
