# 数字华容道 - 构建指南

## 项目简介

这是一个使用 Flutter 开发的跨平台数字华容道游戏（15 puzzle / 滑块拼图）。

## APK 文件位置

构建成功的 APK 文件位于：
```
build\app\outputs\flutter-apk\app-release.apk
```

## 项目特点

✨ **游戏功能**
- 经典数字华容道玩法（支持 3×3 到 6×6 多种难度）
- 流畅的动画效果
- 计时和步数统计
- 支持深色模式
- 现代化的 Material Design 3 界面

🛠️ **技术特性**
- Flutter 3.24.5
- 跨平台支持（Android/iOS/Web/Desktop）
- 纯 Dart 实现，无原生代码
- 优化的包体积（20.4MB）

## 构建步骤

### 1. 环境准备

确保已安装：
- Flutter SDK 3.0.0+
- Android SDK (用于 Android 打包)
- JDK 8 或更高版本

### 2. 配置国内镜像

为加速下载，项目已配置以下镜像：

**Flutter Pub 镜像**（在终端设置）：
```bash
setx PUB_HOSTED_URL "https://pub.flutter-io.cn"
setx FLUTTER_STORAGE_BASE_URL "https://storage.flutter-io.cn"
```

或者运行项目根目录的 `setup_flutter_mirror.bat`

**Gradle 镜像**（已在配置文件中设置）：
- 阿里云 Maven 镜像
- 腾讯云 Gradle 镜像

### 3. 获取依赖

```bash
flutter pub get
```

### 4. 构建 APK

```bash
# 构建通用 APK
flutter build apk --release

# 构建分平台 APK（体积更小）
flutter build apk --split-per-abi
```

### 5. 安装到设备

```bash
flutter install
```

或直接将 APK 文件传输到 Android 设备安装。

## 项目结构

```
lib/
├── main.dart                 # 应用入口
├── models/
│   └── puzzle_model.dart    # 游戏逻辑模型
├── screens/
│   └── game_screen.dart     # 主游戏界面
└── widgets/
    ├── game_stats.dart      # 统计信息组件
    ├── puzzle_board.dart    # 拼图板组件
    └── puzzle_tile.dart     # 拼图方块组件
```

## 开发运行

```bash
# 运行调试版本
flutter run

# 运行并启用热重载
flutter run --hot

# 检查环境
flutter doctor
```

## 常见问题

### Q: 构建时遇到 JDK 兼容性问题
A: 本项目已移除 shared_preferences 依赖以避免 JDK 转换错误。如需持久化存储，请使用其他方案。

### Q: Gradle 下载慢
A: 项目已配置国内镜像，如仍然缓慢，可以：
1. 手动下载 Gradle 到 `.gradle/wrapper/dists/` 目录
2. 使用 VPN 或代理

### Q: 图标显示问题
A: 项目使用 XML drawable 作为图标。如需自定义图标，可以：
1. 准备不同尺寸的 PNG 图片
2. 放入对应的 mipmap-* 目录
3. 修改 AndroidManifest.xml 中的图标引用

## 许可证

MIT License

## 技术支持

如有问题，请检查：
1. Flutter 版本是否 >= 3.0.0
2. Android SDK 是否正确安装
3. 网络连接是否正常

---

**构建日期**: 2025-11-15
**Flutter 版本**: 3.24.5
**APK 大小**: 20.4MB

