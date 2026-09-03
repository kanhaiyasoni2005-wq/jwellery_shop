import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/api_fatch/presentation/controller/currency_api_services.dart';
import 'package:jwellery_shop/features/api_fatch/presentation/controller/metal_api_service.dart';


class MetalProvider extends ChangeNotifier {

  final MetalApiService _metalApiService =
      MetalApiService();

  final CurrencyApiService _currencyApiService =
      CurrencyApiService();

  double? gold24k;
  double? gold22k;
  double? gold18k;
  double? silver;

  double? usdToInr;

  bool isLoading = false;

  String? error;

  Future<void> fetchMetalPrices() async {

    try {

      isLoading = true;
      error = null;

      notifyListeners();

      // Gold price USD / troy ounce
      final goldUsd =
          await _metalApiService.getGoldPrice();

      // Silver price USD / troy ounce
      final silverUsd =
          await _metalApiService.getSilverPrice();

      // USD -> INR
      final exchangeRate =
          await _currencyApiService.getUsdToInr();

      usdToInr = exchangeRate;

      // Troy ounce -> gram
      const double troyOunceToGram =
          31.1034768;

      // Gold USD/gram
      final goldUsdPerGram =
          goldUsd / troyOunceToGram;

      // Silver USD/gram
      final silverUsdPerGram =
          silverUsd / troyOunceToGram;

      // Gold 24K INR/gram
      gold24k =
          goldUsdPerGram * exchangeRate;

      // 22K = 24K × 22/24
      gold22k =
          gold24k! * (22 / 24);

      // 18K = 24K × 18/24
      gold18k =
          gold24k! * (18 / 24);

      // Silver INR/gram
      silver =
          silverUsdPerGram * exchangeRate;

    } catch (e) {

      error = e.toString();

    } finally {

      isLoading = false;

      notifyListeners();
    }
  }
}