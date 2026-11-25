class UnitDefinition {
  const UnitDefinition({
    required this.name,
    required this.category,
    required this.symbol,
    required this.baseFactor,
  });

  final String name;
  final String category;
  final String symbol;

  /// Multiplier used to convert this unit to the category's chosen base unit.
  final double baseFactor;
}
