import 'dart:convert';
import 'package:http/http.dart' as http;

class CurrencyApiService {

  Future<double> getUsdToInr() async {

    final response = await http.get(
      Uri.parse(
        "https://open.er-api.com/v6/latest/USD",
      ),
    );

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to fetch USD/INR rate",
      );
    }

    final data = jsonDecode(response.body);

    final rates = data["rates"];

    return (rates["INR"] as num).toDouble();
  }
}