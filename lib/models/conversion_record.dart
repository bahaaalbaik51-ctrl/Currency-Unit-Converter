enum ConversionType { currency, unit }

class ConversionRecord {
  const ConversionRecord({
    required this.type,
    required this.inputAmount,
    required this.fromCode,
    required this.toCode,
    required this.result,
    required this.convertedAt,
  });

  final ConversionType type;
  final double inputAmount;
  final String fromCode;
  final String toCode;
  final double result;
  final DateTime convertedAt;
}
