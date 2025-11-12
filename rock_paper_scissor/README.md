# Rock Paper Scissors AI 🖐️

A mobile application built with Flutter that allows users to play a real-time game of Rock-Paper-Scissors against a computer AI using their device's camera. The app uses a custom-trained TensorFlow Lite model to recognize the player's hand gesture.

## 🌟 Key Features

- **Real-Time Gesture Recognition**: Uses the phone's camera to detect the player's move.
- **On-Device AI**: All machine learning inference happens locally, requiring no internet connection.
- **Modern & Animated UI**: A clean, responsive, and engaging user interface built with Flutter.
- **Polished Experience**: Features a native splash screen, an animated intro, a game guide, and score tracking.
- **Professional Architecture**: Built with a scalable folder structure, separating UI, services, and core logic.

## 📸 Screenshots

<img src="screenshots/welcome.jpg" width="250"> <img src="screenshots/game.jpg" width="250"> <img src="screenshots/guide.jpg" width="250">

## 🚀 Try the App!

If you want to test the app without setting up the Flutter development environment, you can directly install the pre-built Android APK from the link below.

1.  **Download the APK:**

    - **[Click here to download `app-release.apk` from Google Drive](https://drive.google.com/file/d/1QIG34sGzAoVGcA1IXCdeB0J4imUHCa4V/view?usp=sharing)**

2.  **Enable Installation:**

    - On your Android device, you will need to allow installations from "unknown sources". This setting is usually found in `Settings > Security` or `Settings > Apps > Special app access`.

3.  **Install:**
    - Open the downloaded `.apk` file from your notifications or file manager and follow the prompts to install the application.

## ⚙️ How It Works

The application leverages a lightweight, on-device machine learning model to provide a seamless experience:

1.  **Camera Stream**: The app uses the `camera` plugin to get a live feed from the front-facing camera.
2.  **Image Processing**: On user command, a single frame is captured from the stream. The image is converted from YUV format to RGB, resized to 150x150 pixels, and normalized.
3.  **Inference**: The processed data is fed into a custom **TensorFlow Lite (TFLite)** image classification model.
4.  **Prediction**: The model outputs a prediction for one of four classes: Rock, Paper, Scissors, or Nothing.
5.  **Game Logic**: The app's logic determines the winner and updates the UI accordingly.

This entire process happens in milliseconds, directly on the user's device.

## 🚀 Getting Started

Follow these instructions to get a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

You need to have the Flutter SDK installed on your machine. For help getting started with Flutter, view the official [online documentation](https://docs.flutter.dev/).

- Flutter SDK (version 3.x.x recommended)
- A connected device (Android or iOS) or an emulator/simulator

### Installation & Setup

1.  **Clone the repository:**

    ```sh
    git clone https://github.com/your-username/your-repo-name.git
    cd your-repo-name
    ```

2.  **Install dependencies:**
    Run the following command to get all the required packages.

    ```sh
    flutter pub get
    ```

3.  **Run the application:**
    Connect your device or start an emulator/simulator, then run the app with the following command.
    ```sh
    flutter run
    ```

The app should now build and launch on your device.

## 🛠️ Built With

- **[Flutter](https://flutter.dev/)** - The UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase.
- **[TensorFlow Lite](https://www.tensorflow.org/lite)** - An open-source deep learning framework for on-device inference.
- **[camera](https://pub.dev/packages/camera)** - Flutter plugin for using the device's camera.
- **[tflite_flutter](https://pub.dev/packages/tflite_flutter)** - Flutter plugin for accessing the TensorFlow Lite API.

## 👨‍💻 Developed By

**Muhammed Musthafa S**

- **Email**: its.musthafa.s@gmail.com
- **GitHub**: [your-github-profile](https://github.com/your-username) <!-- Optional: Add a link to your GitHub profile -->

---
