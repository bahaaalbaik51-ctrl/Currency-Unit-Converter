# Architecture & Project Setup

## Selected approach
The app uses a simple layered structure:
- **Presentation:** screens and reusable widgets.
- **State:** `ConverterState`, based on Flutter SDK `ChangeNotifier`.
- **Domain/data models:** currency, unit definition, and conversion record.
- **Services:** exchange-rate service contract; concrete API integration is added later.

## Architecture diagram
```mermaid
flowchart TD
    U[User] --> UI[Flutter UI: Screens and Widgets]
    UI <--> S[ConverterState: ChangeNotifier]
    S --> M[Models: Currency, UnitDefinition, ConversionRecord]
    S --> L[Conversion Logic]
    L --> H[Local Conversion History]
    L --> API[ExchangeRateService]
    API --> EXT[Exchange Rate REST API]
```

## Why ChangeNotifier?
- It is included in the Flutter SDK.
- It allows state changes to notify listening widgets.
- It avoids adding a third-party package during the setup phase.
- It is sufficient for the initial scope of this small application.

## Data flow
1. The user enters an amount and chooses source and target values.
2. A screen sends the requested action to the state/business-logic layer.
3. The state layer validates inputs and invokes conversion logic.
4. Currency conversion requests a rate through `ExchangeRateService`.
5. Unit conversion uses locally defined conversion factors.
6. A successful conversion can be added to conversion history.
7. Listening widgets rebuild when `ChangeNotifier` notifies them.

## Boundaries and assumptions
- The exact exchange-rate provider/API has not yet been selected.
- Storage technology for persistent history has not yet been selected.
- These decisions should be coordinated with the teammate responsible for data/backend.
