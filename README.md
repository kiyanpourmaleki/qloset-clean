# qloset

A Flutter project.

## Getting Started (Visual Studio Code)

Follow these steps to set up the project locally using **Visual Studio Code (VS Code)**.

---

### Prerequisites

- Install Flutter: https://docs.flutter.dev/get-started/install (ensure it's added to your `PATH`)  
- Install Visual Studio Code: https://code.visualstudio.com/  
- Recommended VS Code extensions:
  - Flutter: https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter
  - Dart: https://marketplace.visualstudio.com/items?itemName=Dart-Code.dart-code
- (Optional) Install Android Studio (for Android emulators) or Xcode (for iOS simulators):
  - Android Studio: https://developer.android.com/studio
  - Xcode: https://developer.apple.com/xcode/
- Verify your environment with:

```bash
flutter doctor
```

---

### Clone the repository

```bash
git clone https://github.com/kiyanpourmaleki/Qloset.git
cd qloset
```

---

### Open the project in VS Code

From your terminal (inside the `qloset` folder):

```bash
code .
```

Or launch VS Code, then **File → Open Folder...** and select the `qloset` folder.

Open the integrated terminal in VS Code with **View → Terminal** or `Ctrl+\` (Windows/Linux) / `⌃\` (macOS).

---

### Install dependencies

```bash
flutter pub get
```

---

### Run the app

Start an emulator (or connect a physical device), then:

```bash
flutter run
```

Or use VS Code: press **F5** or go to **Run → Start Debugging** and choose the target device.

---

### Useful commands

Format code:

```bash
flutter format .
```

Run tests:

```bash
flutter test
```

Static analysis:

```bash
flutter analyze
```

Hot reload / restart tips:

- Hot reload (while running): press `r` in the terminal or click the Hot Reload button in VS Code.  
- Hot restart: press `R` in the terminal or click the Hot Restart button.

View logs:

```bash
flutter logs
```

---

### Contribution basics

Create a feature branch:

```bash
git checkout -b feat/your-feature-name
```

Commit and push:

```bash
git add .
git commit -m "feat: short description"
git push origin feat/your-feature-name
```

Open a Pull Request on GitHub and request a review.

---

### Resources

- Flutter documentation: https://docs.flutter.dev/  
- Write your first Flutter app: https://docs.flutter.dev/get-started/codelab  
- Flutter Cookbook: https://docs.flutter.dev/cookbook
