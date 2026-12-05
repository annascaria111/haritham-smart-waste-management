# Haritham – Smart Waste Collection Management System

Haritham is a smart waste collection management system designed to digitalize and simplify waste collection activities for Haritha Karma Sena workers and residents.

The system provides a digital platform for residents to request waste collection services, workers to manage assigned collections, and administrators to monitor and manage waste management activities.

## Project Overview

The project consists of three main modules:

- **Resident Module:** Allows residents to manage waste collection requests, submit complaints, view notifications, and communicate with workers.
- **Worker Module:** Enables Haritha Karma Sena workers to view assigned collection requests, manage collection activities, and communicate with residents.
- **Admin Dashboard:** Provides administrators with an interface to manage requests, view worker details, monitor complaints, and view payment records.

## Key Features

### Resident Module
- User registration and login
- Resident dashboard
- Submit waste collection requests
- View collection request status
- Submit complaints
- View notifications
- Chat with workers
- Logout functionality

### Worker Module
- Worker login
- Worker dashboard
- View assigned collection requests
- Update collection status
- View resident details associated with requests
- Chat with residents
- Logout functionality

### Admin Dashboard
- Admin login
- Dashboard overview
- View and manage collection requests
- View worker information
- Monitor resident complaints
- View payment records
- Manage collection request assignments and status

### Messaging System
- Communication between residents and workers
- User-based chat access
- Store and retrieve messages using Supabase
- View conversation history

## Technologies Used

| Component | Technology |
|---|---|
| Mobile Application | Flutter |
| Programming Language | Dart |
| Admin Dashboard | HTML, CSS, JavaScript |
| Backend and Database | Supabase |
| Authentication | Supabase Authentication |
| Database Security | Row Level Security (RLS) |
| Version Control | Git and GitHub |

## Database

The project uses Supabase for authentication and data management.

Main database tables include:

- `profiles` – User profile information and roles
- `worker_details` – Worker information
- `collection_requests` – Waste collection requests
- `complaints` – Resident complaints
- `payments` – Payment records
- `attendance` – Worker attendance records
- `collection_messages` – Resident and worker messages

## Project Structure

```text
haritham-smart-waste-management/
│
├── lib/
│   ├── main.dart
│   ├── login.dart
│   ├── register.dart
│   ├── resident_dashboard.dart
│   ├── worker_dashboard.dart
│   ├── request.dart
│   ├── complaint.dart
│   ├── notification.dart
│   ├── payment.dart
│   └── chat_page.dart
│
├── admin_dashboard/
│   ├── index.html
│   ├── login.html
│   ├── app.js
│   ├── style.css
│   └── supabase.js
│
├── android/
├── ios/
├── web/
├── windows/
├── linux/
├── macos/
├── test/
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Installation and Setup

### Prerequisites
- Flutter SDK
- Dart SDK
- Visual Studio Code or another code editor
- Supabase account

### 1. Clone the Repository

```bash
git clone https://github.com/annascaria111/haritham-smart-waste-management.git
```

### 2. Navigate to the Project Directory

```bash
cd haritham-smart-waste-management
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Configure Supabase

Configure your Supabase project URL and publishable key in the appropriate application configuration files.

Ensure the required database tables, authentication settings, and Row Level Security policies are configured.

### 5. Run the Flutter Application

```bash
flutter run
```

### 6. Run the Admin Dashboard

Open the `admin_dashboard` folder in your code editor and run `index.html` using a local development server.

## Developer

**Developed by Anna Scaria**

---

*Haritham – Smart Solutions for Better Waste Management.*