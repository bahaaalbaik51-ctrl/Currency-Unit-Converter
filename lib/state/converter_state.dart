import 'package:flutter/foundation.dart';

import '../models/conversion_record.dart';

/// Central application state using Flutter SDK ChangeNotifier.
/// No third-party state-management package is required.
class ConverterState extends ChangeNotifier {
  final List<ConversionRecord> _history = [];

  List<ConversionRecord> get history => List.unmodifiable(_history);

  void addToHistory(ConversionRecord record) {
    _history.insert(0, record);
    notifyListeners();
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
}
