# Small Tools

A Flutter toolbox with a day counter and a date-range calculator.

- [English](README.md)
- [繁體中文](README.zh-TW.md)

Day counts use calendar dates in UTC so results stay correct across daylight-saving changes, leap years, and year boundaries.

## Features

- Day Counter: elapsed and inclusive days from a chosen start date until today
- Day Duration: elapsed and inclusive days between two dates
- English and Traditional Chinese (繁體中文)
- Light and dark themes that follow the system
- Start dates for the day counter cannot be later than today

## Requirements

- Flutter 3.x
- Desktop, mobile, or web target supported by Flutter

## Setup

```bash
git clone https://github.com/ConnectionOuOb/Small_Tools.git
cd Small_Tools
flutter pub get
flutter run
```

## Build

```bash
flutter build linux
flutter build windows
flutter build macos
flutter build web
```

## Tests

```bash
flutter analyze --no-fatal-infos
flutter test
```

The date tests cover leap years, century leap-year rules, year boundaries, and daylight-saving transitions.

## Date counting

- **Days since start** and **days between** are elapsed calendar days. The same calendar day is `0`.
- **Inclusive days** count both the start date and the end date. The same calendar day is `1`.
- The day counter rejects a start date after today.

See [docs/dates.md](docs/dates.md) for the calendar rules.

## Branches

- `main`: production
- `dev`: preview

## License

This repository does not currently include a LICENSE file.
