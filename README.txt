TRUCK MANAGER - ANDROID APP PROJECT
===================================
Your app is www/index.html. Edit it, rebuild, install the new APK over the old one: your data stays.

OPTION A - Build on your computer (needs Node.js 22+, Android Studio with Android SDK 36)
  Windows : double-click build-apk.bat
  Mac/Linux: ./build-apk.sh
  APK is created at: android/app/build/outputs/apk/debug/app-debug.apk
  Send the APK to the phone and install it (allow "Install unknown apps").

OPTION B - Build online, nothing to install (free GitHub account)
  1. Create a new PRIVATE repository on github.com and upload ALL files of this folder
     (including the hidden .github folder).
  2. Open the Actions tab > "Build APK" > Run workflow.
  3. After about 5-10 minutes open the finished run and download "truck-manager-apk".
     Unzip it and install app-debug.apk on the phone.

DATA SAFETY
  * Data is saved on the phone automatically after every entry.
  * Always install a new APK OVER the old app. Do not uninstall first.
  * Keep debug.keystore safe: every APK signed with it can update the old app.
  * Uninstalling the app or clearing its data erases the data: use Data > Export Backup (JSON) first.
