# VDemo Flutter App 🚀

[![Flutter](https://img.shields.io/badge/Flutter-3.13-blue?logo=flutter)](https://flutter.dev/)  
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A Flutter project template for **video calling applications** using **Agora SDK**, **offline caching**, and **BLoC architecture**. Designed for **rapid prototyping**, **demos**, and **production-ready apps**.

---

## Features ✨

- Real-time **video calls** using **Agora SDK**
- **Screen sharing** support
- State management with **BLoC**
- Offline caching for user lists using **Hive**
- Responsive UI using **Flutter ScreenUtil**
- Centralized configuration for **login credentials, email, password, App_ID, and Agora Token**

---

## Project Structure
lib/
├── core/
│ └── constants/
│     └── app_configs/ # App configuration constants (Login, Email, Password, Agora App ID, Agora Token)
├── data/
│ ├── api/ # API constants and endpoints
│ ├── models/ # Data models (e.g., UserModel)
│ └── repositories/ # API service, data providers
├── features/
│ ├── auth/ # Authentication feature (Bloc, UI) 
│ ├── users/ # User list feature (Bloc, UI)
│ └── video_call/ # Video call feature (Bloc, UI)
└── main.dart # App entry point
