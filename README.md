# Currency & Unit Converter — Phase 1C

## Project overview
A Flutter application concept for:
- Currency conversion using exchange-rate data.
- Offline unit conversion.
- Keeping a local history of conversions.

## Technology decisions
- **Framework:** Flutter
- **Language:** Dart
- **State management:** Flutter SDK's built-in `ChangeNotifier` with `ListenableBuilder`.
- **External Flutter packages:** None selected for Phase 1C.

> This keeps the initial setup Flutter/Dart-only. The team can revisit the state-management decision together before implementation if the course requires a specific package.

## Phase 1C deliverables
1. Proposed repository and project structure.
2. State-management decision and rationale.
3. Architecture diagram.
4. Data-model diagram.
5. Initial Flutter/Dart source skeleton.

## Proposed folder structure
```text
currency_unit_converter/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── models/
│   │   ├── currency.dart
│   │   ├── conversion_record.dart
│   │   └── unit_definition.dart
│   ├── state/
│   │   └── converter_state.dart
│   ├── screens/
│   │   └── home_screen.dart
│   ├── services/
│   │   └── exchange_rate_service.dart
│   └── utils/
│       └── app_constants.dart
├── docs/
│   ├── architecture.md
│   └── data_model.md
├── test/
│   └── README.md
├── assets/
│   └── README.md
├── .gitignore
├── pubspec.yaml
└── README.md
```

## GitHub setup (manual account action)
Create a GitHub repository named `currency-unit-converter`, then upload/push this project.
Suggested description:
`A Flutter app for currency and unit conversion with conversion history.`

Add your two teammates as collaborators. Do not publish API keys or passwords in the repository.

## How to use this package
1. Install Flutter SDK and verify it with `flutter doctor`.
2. Create a Flutter project: `flutter create currency_unit_converter`.
3. Copy/merge the contents of this package into the generated project, keeping the generated platform folders (`android/`, `ios/`, etc.).
4. From the project root run:
   ```bash
   flutter pub get
   flutter run
   ```

## Current scope
This is a Phase 1C architecture/setup starter, not the completed converter. API integration, conversion calculations, persistent history, full UI, and tests belong to later implementation work.
