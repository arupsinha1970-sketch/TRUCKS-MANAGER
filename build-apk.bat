@echo off
REM Builds app-debug.apk for the Truck Manager app (Windows)
cd /d "%~dp0"
call npm install || goto :err
if not exist android call npx cap add android
if errorlevel 1 goto :err
copy /y signing.gradle android\app\signing.gradle >nul
findstr /c:"signing.gradle" android\app\build.gradle >nul || (echo.>>android\app\build.gradle & echo apply from: 'signing.gradle'>>android\app\build.gradle)
if not exist android\local.properties if "%ANDROID_HOME%"=="" if exist "%LOCALAPPDATA%\Android\Sdk" (
  set "SDKP=%LOCALAPPDATA%\Android\Sdk"
  call set "SDKP=%%SDKP:\=/%%"
  call echo sdk.dir=%%SDKP%%> android\local.properties
)
call npx cap sync android || goto :err
cd android
call gradlew.bat assembleDebug || goto :err
echo.
echo DONE. APK: %cd%\app\build\outputs\apk\debug\app-debug.apk
pause
exit /b 0
:err
echo.
echo BUILD FAILED. Read the message above.
pause
exit /b 1
