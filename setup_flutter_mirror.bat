@echo off
echo 正在配置Flutter国内镜像...
setx PUB_HOSTED_URL "https://pub.flutter-io.cn"
setx FLUTTER_STORAGE_BASE_URL "https://storage.flutter-io.cn"
echo.
echo 配置完成！
echo 请重新打开命令行窗口以使环境变量生效。
pause

