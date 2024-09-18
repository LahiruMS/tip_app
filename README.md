# Tip App


## Prerequisites

Before you begin, ensure you have met the following requirements:

- You have a computer running a recent version of macOS, Windows, or Linux.
- You have installed Flutter SDK.
- You have installed Visual Studio Code or Android Studio.
- You have a device connected via USB or an emulator running.

## Setup

### 1. Install Flutter SDK

#### On macOS:

1. Download the latest stable Flutter SDK from the [official Flutter website](https://flutter.dev/docs/get-started/install/macos).
2. Extract the downloaded zip file and move it to a desired installation location, for example:

    ```bash
    cd ~/development
    unzip ~/Downloads/flutter_macos_<version>.zip
    ```

3. Add Flutter to your PATH:

    ```bash
    export PATH="$PATH:`pwd`/flutter/bin"
    ```

4. Verify the installation:

    ```bash
    flutter doctor
    ```

#### On Windows:

1. Download the latest stable Flutter SDK from the [official Flutter website](https://flutter.dev/docs/get-started/install/windows).
2. Extract the zip file and place the contained `flutter` in the desired installation location, for example `C:\src\flutter`.
3. Add Flutter to your PATH:

    ```powershell
    setx /M PATH "C:\src\flutter\bin;%PATH%"
    ```

4. Verify the installation:

    ```powershell
    flutter doctor
    ```

#### On Linux:

1. Download the latest stable Flutter SDK from the [official Flutter website](https://flutter.dev/docs/get-started/install/linux).
2. Extract the file in the desired installation location:

    ```bash
    cd ~/development
    tar xf ~/Downloads/flutter_linux_<version>-stable.tar.xz
    ```

3. Add Flutter to your PATH:

    ```bash
    export PATH="$PATH:`pwd`/flutter/bin"
    ```

4. Verify the installation:

    ```bash
    flutter doctor
    ```

### 2. Install Android Studio or Visual Studio Code

#### Android Studio:

1. Download and install [Android Studio](https://developer.android.com/studio).
2. Open Android Studio, go to `Preferences` > `Plugins`, and search for and install the Flutter and Dart plugins.

#### Visual Studio Code:

1. Download and install [Visual Studio Code](https://code.visualstudio.com/).
2. Open Visual Studio Code, go to the Extensions view by clicking on the Extensions icon in the Activity Bar on the side of the window.
3. Search for and install the Flutter and Dart extensions.

### 3. Set Up the Flutter Environment

1. Open a terminal (or command prompt on Windows).
2. Run `flutter doctor` to check for any remaining setup requirements.

### 4. Clone the Repository

If you haven't already, clone the repository to your local machine using:

```bash
git clone https://github.com/Parallax-Projects/tipapp-mobile-app.git
 ```

### 5. Get Project Dependencies
Navigate to your project directory and install the required dependencies:

```bash
flutter pub get
 ```

### 6. Running the Project
You can run the project using any of the following methods:

### Using Visual Studio Code
1. Open Visual Studio Code.
2. Open your project folder: File > Open Folder and select your project directory.
3. Press F5 to start debugging the application.


### Using Android Studio
1. Open Android Studio.
2. Click on Open an existing Android Studio project and select your project directory.
3. Click on the Run button or press Shift + F10 to run the application.

