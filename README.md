# 🌍 WorldWise - Discover the World

WorldWise is a feature-rich, educational Flutter application designed to help users discover the world every day. It provides deep insights into different countries, their cultures, geographies, and allows users to test their knowledge through interactive quizzes.

## ✨ Features

- **Daily Discovery:** Explore a new country every time you open the app.
- **Explore Countries:** Browse, search, and filter through a comprehensive list of countries fetched from a real API.
- **Smart Pagination:** Smooth scrolling experience with data loaded in chunks.
- **Interactive Quizzes:** Test your knowledge about capitals and currencies with dynamic, randomized questions.
- **Favorites:** Save your favorite countries locally to revisit them anytime.
- **Authentication:** Secure login screen with form validation.
- **Dark/Light Mode:** Switch seamlessly between themes with local persistence.
- **Robust Error Handling:** Graceful handling of network errors with retry mechanisms.

## 🛠️ Tech Stack & Packages

- **Framework:** [Flutter](https://flutter.dev/)
- **State Management:** [flutter_riverpod](https://pub.dev/packages/flutter_riverpod)
- **Navigation:** [go_router](https://pub.dev/packages/go_router)
- **Networking:** [dio](https://pub.dev/packages/dio)
- **Local Storage:** [shared_preferences](https://pub.dev/packages/shared_preferences)

## 🏗️ Architecture & Folder Structure

```text
lib/
├── core/           # Core configurations (Theme, Router)
├── data/           # Models, API services, and Repositories
├── features/       # UI Screens
├── providers/      # Riverpod State Notifiers and Providers
├── shared/         # Reusable widgets
└── main.dart       # Entry point




🚀 How to Run


Clone the repository: git clone https://github.com/khalid2006-AI/world_wise.git

Navigate to the project directory: cd world_wise

Install dependencies: flutter pub get

Run the app: flutter run

## 📱 Screenshots

<img width="362" height="738" alt="explore" src="https://github.com/user-attachments/assets/9f0e4401-496d-4159-9cfd-836249927041" />

<img width="366" height="742" alt="favorites" src="https://github.com/user-attachments/assets/04345e0d-4264-457d-89ab-6a5f821f7718" />

<img width="385" height="747" alt="home" src="https://github.com/user-attachments/assets/7b9444e5-4a02-4a22-82f6-08eb23ea8864" />

<img width="386" height="747" alt="login" src="https://github.com/user-attachments/assets/4ffc40f5-05d6-4143-ad1e-6e2eb1cb45ab" />

<img width="380" height="742" alt="profile" src="https://github.com/user-attachments/assets/99abd8e6-bf08-455a-8669-d49eb9072e2f" />

<img width="362" height="746" alt="quiz" src="https://github.com/user-attachments/assets/4e7e3cf1-2467-4570-b096-f3c35acca8d6" />


👨‍💻 Author
- Khalid Hassan Mohamed Mansour
- Ziad Ahmed Mhana
- Eyad Yasser EL-rayes
- Saied Abdullah El-oney
