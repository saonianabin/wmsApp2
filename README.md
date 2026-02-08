# 仓库管理系统 (WMS) - Flutter 应用

这是一个使用 Flutter 3.19.6 开发的现代化仓库管理系统，支持多平台（Android, iOS, Web, Windows, macOS, Linux）。

## 功能特性

### 核心功能
- **仪表盘**: 实时显示关键指标和统计数据
- **库存管理**: 完整的库存物品管理与搜索功能
- **移动管理**: 入库和出库操作管理
- **库存调整**: 库存调整和更正功能
- **扫描功能**: 模拟扫描二维码进行移动操作

### 用户功能
- **个人信息管理**: 编辑个人资料和设置
- **主题切换**: 深色/浅色模式和工业主题切换
- **多语言支持**: 简体中文和英文支持
- **搜索功能**: 高级搜索和过滤功能

## 技术栈

- **Flutter 3.19.6**
- **Dart 3.3.4**
- **Material 3** 设计语言
- **Provider** 状态管理
- **Mock Data** 模拟数据

## 安装与运行

### 先决条件
- Flutter SDK 3.19.6
- Dart SDK 3.3.4
- Android Studio / Xcode (用于移动开发)
- Visual Studio Code (推荐)

### 运行应用

```bash
# 克隆仓库
git clone https://github.com/your-repo/wmsapp2.git

# 进入项目目录
cd wmsapp2

# 安装依赖
flutter pub get

# 运行应用
flutter run
```

### 构建应用

```bash
# 构建 Android APK
flutter build apk

# 构建 iOS IPA
flutter build ios

# 构建 Web 应用
flutter build web

# 构建 Windows 应用
flutter build windows

# 构建 macOS 应用
flutter build macos

# 构建 Linux 应用
flutter build linux
```

## 项目结构

```
lib/
├── main.dart                  # 主入口文件
├── models/                    # 数据模型
│   ├── inventory_item.dart     # 库存物品模型
│   ├── movement.dart           # 移动单据模型
│   ├── adjustment.dart         # 调整单据模型
│   ├── user.dart               # 用户模型
│   └── dashboard_stats.dart    # 仪表盘统计模型
├── mock_data/                 # 模拟数据
│   ├── inventory_mock.dart     # 模拟库存数据
│   ├── movement_mock.dart      # 模拟移动数据
│   ├── adjustment_mock.dart    # 模拟调整数据
│   ├── user_mock.dart          # 模拟用户数据
│   └── dashboard_mock.dart     # 模拟仪表盘数据
├── screens/                   # 界面屏幕
│   ├── main_screen.dart        # 主屏幕（底部导航）
│   ├── dashboard_screen.dart   # 仪表盘屏幕
│   ├── inventory_screen.dart   # 库存列表屏幕
│   ├── inventory_detail_screen.dart # 库存详情屏幕
│   ├── movement_screen.dart    # 移动列表屏幕
│   ├── movement_detail_screen.dart # 移动详情屏幕
│   ├── scan_movement_screen.dart # 扫描移动屏幕
│   ├── adjustment_screen.dart  # 调整列表屏幕
│   ├── adjustment_detail_screen.dart # 调整详情屏幕
│   ├── settings_screen.dart    # 设置屏幕
│   └── widgets/               # 自定义组件
│       ├── dashboard_stats_card.dart # 仪表盘统计卡片
│       ├── recent_movements.dart # 最近移动组件
│       └── low_stock_items.dart # 低库存物品组件
├── services/                  # 服务层
│   └── app_state.dart          # 应用状态管理
├── themes/                    # 主题配置
│   └── app_themes.dart         # 应用主题定义
└── utils/                     # 工具类
```

## 主题设计

应用提供三种主题选择：

1. **浅色主题**: 现代化 Material 3 设计
2. **深色主题**: 适合夜间使用
3. **工业主题**: 模拟工业环境的界面风格

## 本地化

应用完全支持简体中文，包括：
- 所有 UI 文本
- 日期和时间格式
- 数字和货币格式
- 中国本地化的设计元素

## 依赖项

主要依赖项包括：
- `flutter`: Flutter SDK
- `cupertino_icons`: iOS 风格图标
- `provider`: 状态管理
- `intl`: 国际化支持
- `shared_preferences`: 本地存储
- `qr_flutter`: QR 码生成
- `flutter_barcode_scanner`: 条码扫描

## 贡献指南

欢迎贡献代码！请遵循以下步骤：

1. Fork 项目
2. 创建您的功能分支 (`git checkout -b feature/your-feature`)
3. 提交您的更改 (`git commit -am 'Add some feature'`)
4. 推送到分支 (`git push origin feature/your-feature`)
5. 创建 Pull Request

## 许可证

本项目采用 MIT 许可证 - 详情请见 LICENSE 文件。

## 联系方式

如有任何问题或建议，请联系：
- 开发团队: wms-developers@company.com
- 技术支持: wms-support@company.com

## 截图

![Dashboard Screen](screenshots/dashboard.png)
![Inventory Screen](screenshots/inventory.png)
![Movement Screen](screenshots/movement.png)
![Settings Screen](screenshots/settings.png)

## 未来计划

- 实时数据同步
- 条码扫描集成
- 高级报表和分析
- 多仓库支持
- 角色和权限管理
- 移动设备优化
