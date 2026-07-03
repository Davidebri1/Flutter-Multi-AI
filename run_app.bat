@echo off
rem -------------------------------------------------
rem Run the multi_ai_flutter Flutter app on Windows
rem -------------------------------------------------
rem Change to the project directory
cd /d "%~dp0"

rem Ensure Flutter SDK is on PATH (adjust if your SDK is elsewhere)
set "FLUTTER_SDK=C:\src\flutter"
if not exist "%FLUTTER_SDK%\bin\flutter.exe" (
  echo ERROR: Flutter SDK not found at %FLUTTER_SDK%.
  echo Please install Flutter or set the correct path.
  pause
  exit /b 1
)
set "PATH=%FLUTTER_SDK%\bin;%PATH%"

rem Get dependencies
flutter pub get
if %errorlevel% neq 0 (
  echo Failed to get Flutter packages.
  pause
  exit /b %errorlevel%
)

rem Run the app on Windows
flutter run -d windows
if %errorlevel% neq 0 (
  echo Flutter run failed with error %errorlevel%.
) else (
  echo Flutter app exited successfully.
)
pause
