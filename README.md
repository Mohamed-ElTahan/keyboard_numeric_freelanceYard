<div align="center">

# 🔒 Keyboard Numeric PIN Entry

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![BLoC](https://img.shields.io/badge/BLoC-State%20Management-blueviolet?style=for-the-badge)](#)

_A clean, production-ready custom PIN entry screen for Flutter applications._

<br>

<img src="assets/keyboard.png" width="300" alt="PIN Entry Preview">

</div>
## ✨ Features

- **🎨 Premium UI Design**: Soft shadows, rounded corners, and a light-themed minimalist aesthetic.
- **⚡ Reactive State Management**: Built on top of the powerful `flutter_bloc` ecosystem using the Cubit pattern.
- **🧱 Native Layouts**: Zero reliance on third-party grid packages; built completely from standard Flutter widgets.
- **📱 Responsive & Accessible**: Ample touch targets (>48dp) and readable typography ensure a smooth user experience.

---

## 🛠️ Architecture

The codebase is modularly structured into dedicated files for readability and maintainability:

- 📂 **`lib/`**
  - 📂 **`cubit/`**
    - 📄 `pin_state.dart` — _Contains the explicit states (Initial, Added, Deleted)._
    - 📄 `pin_cubit.dart` — _Manages the logic and state transitions._
  - 📂 **`ui/`**
    - 📄 `pin_entry_screen.dart` — _The beautifully crafted UI for the numeric keypad._
  - 📄 `main.dart` — _Application entry point and Theme configuration._

  <div align="center">
    <sub>Developed by Eng. Mohamed ElTahan</sub>
  </div>

---
