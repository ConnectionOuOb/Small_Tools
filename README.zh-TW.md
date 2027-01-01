# 工具箱

以 Flutter 製作的工具箱，提供日數計算與日期區間計算。

- [English](README.md)
- [繁體中文](README.zh-TW.md)

天數以 UTC 日曆日期計算，因此日光節約時間、閏年與跨年都不會算錯。

## 功能

- 日數計算：從選定起始日到今天的經過天數與含起迄日天數
- 日期區間：兩個日期之間的經過天數與含起迄日天數
- 英文與繁體中文
- 跟隨系統的淺色與深色主題
- 日數計算的起始日不可晚於今天

## 需求

- Flutter 3.x
- Flutter 支援的桌面、行動或網頁目標

## 安裝

```bash
git clone https://github.com/ConnectionOuOb/Small_Tools.git
cd Small_Tools
flutter pub get
flutter run
```

## 建置

```bash
flutter build linux
flutter build windows
flutter build macos
flutter build web
```

## 測試

```bash
flutter analyze --no-fatal-infos
flutter test
```

日期測試涵蓋閏年、世紀閏年規則、跨年，以及日光節約時間轉換。

## 天數計算

- **距今天數**與**相隔天數**是經過的日曆天數。同一天為 `0`。
- **含起迄日**會把起始日與結束日都算進去。同一天為 `1`。
- 日數計算不接受晚於今天的起始日。

日曆規則見 [docs/dates.zh-TW.md](docs/dates.zh-TW.md)。

## 分支

- `main`：正式版
- `dev`：預覽版

## 授權

本儲存庫目前沒有 LICENSE 檔案。
