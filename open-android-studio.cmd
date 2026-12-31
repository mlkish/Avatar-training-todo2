@echo off
setlocal
tasklist /FI "IMAGENAME eq studio64.exe" | find /I "studio64.exe" >nul
if not errorlevel 1 (
  echo Close all Android Studio windows first, then run this file again.
  pause
  exit /b 1
)
set "TEMP=D:\FlutterWork\temp"
set "TMP=D:\FlutterWork\temp"
set "GRADLE_USER_HOME=D:\FlutterWork\gradle"
set "PUB_CACHE=D:\FlutterWork\pub-cache"
set "STUDIO_PROPERTIES=D:\FlutterWork\studio.properties"
start "" "C:\Program Files\Android\Android Studio\bin\studio64.exe" "%~dp0"
