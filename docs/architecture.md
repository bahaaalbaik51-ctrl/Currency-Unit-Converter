
# Architecture & Project Setup

## Selected approach

The app uses a simple layered architecture:

- **Presentation:** Flutter screens and reusable widgets.
- **State Management:** Provider package using ChangeNotifier and ChangeNotifierProvider.
- **Domain/Data Models:** Currency, UnitDefinition, and ConversionRecord.
- **Services:** Exchange-rate service for communication with an external REST API.

## Architecture diagram

```mermaid
flowchart TD
    U[User] --> UI[Flutter UI: Screens and Widgets]
    UI <--> P[Provider: ChangeNotifierProvider]
    P <--> S[ConverterState: ChangeNotifier]
    S --> M[Models: Currency, UnitDefinition, ConversionRecord]
    S --> L[Conversion Logic]
    L --> H[Local Conversion History]
    L --> API[ExchangeRateService]
    API --> EXT[Exchange Rate REST API]
```

## State Management Choice: Provider

Provider is selected as the state-management solution for this application.

The application uses:

- ChangeNotifier to manage application state.
- ChangeNotifierProvider to provide state to the widget tree.
- Consumer or context.watch to listen for state changes.

## Why Provider?

- It is one of the options listed in the project requirements.
- It integrates with Flutter applications.
- It separates UI components from application state.
- It allows widgets to rebuild when application data changes.
- It is suitable for the scope and size of this project.

## Data Flow

1. The user enters an amount and selects source and target values.
2. The screen accesses application state through Provider.
3. ConverterState validates inputs and handles application logic.
4. Currency conversion requests exchange rates through ExchangeRateService.
5. Unit conversion uses locally defined conversion factors.
6. Successful conversions can be added to local conversion history.
7. Listening widgets rebuild when ChangeNotifier notifies them.

## Boundaries and Assumptions

- The exact exchange-rate API provider has not yet been selected.
- Persistent storage technology for conversion history has not yet been selected.
- These decisions will be coordinated with the teammate responsible for data and backend development.
