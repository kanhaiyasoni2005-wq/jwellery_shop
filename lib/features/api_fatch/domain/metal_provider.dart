import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/api_fatch/presentation/controller/metal_api_service.dart';

class MetalProvider extends ChangeNotifier {
  final MetalApiService _metalApiService = MetalApiService();

  double? gold24k;
  double? gold22k;
  double? gold18k;
  double? silver;

  bool isLoading = false;
  String? error;

  Future<void> fetchMetalPrices() async {
    try {
      isLoading = true;
      error = null;

      notifyListeners();

      // API se Gold + Silver dono INR/gram me milenge
      final prices = await _metalApiService.getPrices();

      final gold = prices["gold"];
      final silverPrice = prices["silver"];

      if (gold == null || silverPrice == null) {
        throw Exception("Gold ya Silver price nahi mila");
      }

      // 24K Gold INR/gram
      gold24k = gold;

      // 22K = 24K × 22 / 24
      gold22k = gold24k! * (22 / 24);

      // 18K = 24K × 18 / 24
      gold18k = gold24k! * (18 / 24);

      // Silver INR/gram
      silver = silverPrice;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}