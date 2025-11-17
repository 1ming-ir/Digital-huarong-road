@echo off
echo Creating launcher icons...

REM 使用Android Studio自带的默认图标
xcopy /Y /I "%LOCALAPPDATA%\Android\Sdk\platforms\android-34\data\res\drawable-hdpi\sym_def_app_icon.png" "android\app\src\main\res\mipmap-hdpi\ic_launcher.png"
xcopy /Y /I "%LOCALAPPDATA%\Android\Sdk\platforms\android-34\data\res\drawable-mdpi\sym_def_app_icon.png" "android\app\src\main\res\mipmap-mdpi\ic_launcher.png"
xcopy /Y /I "%LOCALAPPDATA%\Android\Sdk\platforms\android-34\data\res\drawable-xhdpi\sym_def_app_icon.png" "android\app\src\main\res\mipmap-xhdpi\ic_launcher.png"
xcopy /Y /I "%LOCALAPPDATA%\Android\Sdk\platforms\android-34\data\res\drawable-xxhdpi\sym_def_app_icon.png" "android\app\src\main\res\mipmap-xxhdpi\ic_launcher.png"
xcopy /Y /I "%LOCALAPPDATA%\Android\Sdk\platforms\android-34\data\res\drawable-xxxhdpi\sym_def_app_icon.png" "android\app\src\main\res\mipmap-xxxhdpi\ic_launcher.png"

echo Done!
pause

