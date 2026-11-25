
abstract interface class ExchangeRateService {
  Future<double> getRate({
    required String baseCurrency,
    required String targetCurrency,
  });
}
