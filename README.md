# PSX Vision Pro Ultra 🚀

Pakistan Stock Exchange's most advanced, high-fidelity investment terminal and portfolio analytics application, engineered with Flutter & Riverpod.

## 🌟 Premium Features

- **Dynamic PSX Market Dashboard**: Real-time mock tickers, index movements, gainers, losers, and trading volumes.
- **Advanced Stock Detail Terminal**: Detailed stock metrics (P/E ratio, Dividend Yield, Volume, 52-Week High/Low) paired with gorgeous high-fidelity line and bar charts (powered by `fl_chart`).
- **Interactive Portfolio Manager**: Track holdings, calculate total value, check realized and unrealized gains/losses, and visually distribute assets in a pie chart.
- **Dividend Terminal & Yield Estimator**: Track past corporate dividend announcements and simulate future yields using an interactive calculator.
- **Smart AI Investment Assistant**: Ask questions and get real-time investment analyses, stock breakdowns, and financial intelligence on PSX companies.
- **Admin Command Panel**: Directly control mock PSX data streams, trigger market events (e.g. system-wide circuit breakers), and adjust individual stock pricing.

## 🛠️ Tech Stack & Architecture

- **UI Framework**: Flutter (Material 3) with full-fidelity Bloomberg/TradingView style glassmorphic themes.
- **State Management**: Riverpod (`flutter_riverpod`) for highly modular, state-driven reactivity.
- **Data Visualization**: Highly custom interactive charts using `fl_chart`.
- **Navigation & Routing**: Clean declarative screen transition systems with `animations` package.

## 🚀 Running Locally

Ensure you have the Flutter SDK installed on your machine (`>=3.0.0 <4.0.0`).

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run Static Analysis
```bash
flutter analyze
```

### 3. Run Tests
```bash
flutter test
```

### 4. Run the Application
```bash
flutter run
```

### 5. Build Release APK
```bash
flutter build apk --release
```
