# Expense Simplified

Expense Simplified is a modern, clean, full-stack expense tracking application designed to help users manage their personal finances effectively.

## 🏗️ Project Structure

This repository is organized as a monorepo containing both the frontend and backend applications:

- **/app**: The mobile application built with Flutter.
- **/server**: The backend REST API built with Spring Boot.

## 🚀 Technologies Used

### Frontend (Mobile App)
- **Framework:** Flutter
- **Language:** Dart
- **State Management:** BLoC / Cubit (`flutter_bloc`)
- **Networking:** Dio
- **UI & Styling:** Glassmorphism, FL Chart
- **Local Persistence:** Shared Preferences

### Backend (Server)
- **Framework:** Spring Boot (Java 17)
- **Database:** PostgreSQL
- **ORM:** Spring Data JPA
- **Security:** Spring Security & JWT (JSON Web Tokens)
- **Build Tool:** Maven

## ✨ Features

- **User Authentication:** Secure login and registration using JWT.
- **Expense Tracking:** Add, view, edit, and delete expenses.
- **Data Visualization:** View expense summaries and statistics using charts.
- **Modern UI:** Clean, intuitive interface with glassmorphism effects.

## 🛠️ Getting Started

### Prerequisites

Make sure you have the following installed on your local development environment:
- [Flutter SDK](https://flutter.dev/docs/get-started/install) (version 3.11.1+)
- [Java Development Kit (JDK) 17](https://adoptium.net/)
- [PostgreSQL](https://www.postgresql.org/download/)

### Backend Setup

1. Navigate to the server directory:
   ```bash
   cd server
   ```
2. Configure the database connection. Check `src/main/resources/application.properties` or `.env` file and update it with your PostgreSQL credentials.
3. Run the backend application using Maven wrapper:
   ```bash
   # On Windows
   mvnw.cmd spring-boot:run
   
   # On macOS/Linux
   ./mvnw spring-boot:run
   ```

### Frontend Setup

1. Navigate to the app directory:
   ```bash
   cd app
   ```
2. Get the Flutter dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application on an emulator or connected device:
   ```bash
   flutter run
   ```
