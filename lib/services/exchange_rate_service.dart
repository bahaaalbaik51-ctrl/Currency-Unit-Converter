/// API integration placeholder.
///
/// The backend/API implementation is intentionally left for the development
/// stage and should be coordinated with the teammate responsible for data
/// and backend work.
abstract interface class ExchangeRateService {
  Future<double> getRate({
    required String baseCurrency,
    required String targetCurrency,
  });
}
