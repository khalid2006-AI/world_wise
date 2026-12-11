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

<p align="center">
  <img src="https://raw.githubusercontent.com/khalid2006-AI/world_wise/main/screenshots/login.png" width="250" />
  <img src="https://raw.githubusercontent.com/khalid2006-AI/world_wise/main/screenshots/home.png" width="250" />
  <img src="https://raw.githubusercontent.com/khalid2006-AI/world_wise/main/screenshots/explore.png" width="250" />
  <img src="https://raw.githubusercontent.com/khalid2006-AI/world_wise/main/screenshots/favorites.png" width="250" />
  <img src="https://raw.githubusercontent.com/khalid2006-AI/world_wise/main/screenshots/quiz.png" width="250" />
  <img src="https://raw.githubusercontent.com/khalid2006-AI/world_wise/main/screenshots/profile.png" width="250" />
</p>


👨‍💻 Author
- Khalid Hassan Mohamed Mansour
- Ziad Ahmed Mhana
- Eyad Yasser EL-rayes
- Saied Abdullah El-oney
