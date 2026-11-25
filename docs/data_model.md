# Data Model

## Data model diagram
```mermaid
classDiagram
    class Currency {
      +String code
      +String name
      +String symbol
    }

    class UnitDefinition {
      +String name
      +String category
      +String symbol
      +double baseFactor
    }

    class ConversionRecord {
      +ConversionType type
      +double inputAmount
      +String fromCode
      +String toCode
      +double result
      +DateTime convertedAt
    }

    class ConversionType {
      <<enumeration>>
      currency
      unit
    }

    ConversionRecord --> ConversionType
```

## Model descriptions
- **Currency:** identifies a currency by its ISO-style code, display name, and symbol.
- **UnitDefinition:** describes a unit, its category, symbol, and factor relative to the category's selected base unit.
- **ConversionRecord:** stores the type, input, source, target, result, and date/time of a conversion.

## Notes
These are initial design models for Phase 1C. The team should confirm the final fields with the backend/data owner before implementation.
