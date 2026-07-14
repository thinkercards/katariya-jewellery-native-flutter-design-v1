# Build the Android APK using GitHub Actions

1. Create a new GitHub repository.
2. Upload all files and folders from this project, including the hidden `.github` folder.
3. Open the repository's **Actions** tab.
4. Select **Build Android APK**.
5. Select **Run workflow**.
6. When the run finishes, open it and download the artifact named **Katariya-Jewellery-Release-APK**.
7. Extract the artifact ZIP to get `app-release.apk`.

This APK uses the current test signing configuration. Before publishing to Google Play, configure a private production signing key and protect it as a GitHub secret.
