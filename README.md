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


<img width="362" height="746" alt="quiz" src="https://github.com/user-attachments/assets/95bf802d-aea8-49d1-ac9e-76ad1fdc8963" />

<img width="380" height="742" alt="profile" src="https://github.com/user-attachments/assets/6250310d-11ed-482f-9818-8d7065c78dce" />

<img width="386" height="747" alt="login" src="https://github.com/user-attachments/assets/5e068881-ae56-485f-af79-99e692cc927a" />

<img width="385" height="747" alt="home" src="https://github.com/user-attachments/assets/91ff228b-da6b-4915-b3d2-c6ea756b41e1" />

<img width="366" height="742" alt="favorites" src="https://github.com/user-attachments/assets/6605c02a-ee56-44d3-8f47-8a1d620eed09" />

<img width="362" height="738" alt="explore" src="https://github.com/user-attachments/assets/604706c7-e221-45dd-ae4f-85b327159467" />





👨‍💻 Author
- Khalid Hassan Mohamed Mansour
- Ziad Ahmed Mhana
- Eyad Yasser EL-rayes
- Saied Abdullah El-oney
