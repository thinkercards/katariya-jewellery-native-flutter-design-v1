@echo off
setlocal
cd /d "%~dp0"
where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter is not available in PATH.
  echo Install Flutter and add flutter\bin to PATH, then run this file again.
  pause
  exit /b 1
)
flutter doctor
if errorlevel 1 goto :failed
flutter clean
if errorlevel 1 goto :failed
flutter pub get
if errorlevel 1 goto :failed
flutter run
if errorlevel 1 goto :failed
exit /b 0

:failed
echo.
echo The Flutter command failed. Review the error shown above.
pause
exit /b 1
