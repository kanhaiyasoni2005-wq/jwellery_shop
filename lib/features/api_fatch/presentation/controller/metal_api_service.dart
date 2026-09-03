import 'dart:convert';
import 'package:http/http.dart' as http;

class MetalApiService {
  static const String baseUrl =
      "https://api.oropocket.com/public/prices";

  Future<Map<String, double>> getPrices() async {
    try {
      final response = await http
          .get(Uri.parse(baseUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception(
          "Status ${response.statusCode}: ${response.body}",
        );
      }

      final json = jsonDecode(response.body);

      final data = json["data"];

      if (data == null) {
        throw Exception("API data missing");
      }

      final gold = (data["gold"]["buy"] as num).toDouble();
      final silver = (data["silver"]["buy"] as num).toDouble();

      return {
        "gold": gold,
        "silver": silver,
      };
    } catch (e) {
      throw Exception("Failed to fetch metal prices: $e");
    }
  }
}