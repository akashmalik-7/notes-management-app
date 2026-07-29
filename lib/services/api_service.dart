import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  Future<Map<String, dynamic>> getDailyQuote() async {
    try {
      final response = await http.get(
        Uri.parse("https://dummyjson.com/quotes/random"),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw "Failed to load quote";
      }
    } catch (e) {
      throw e.toString();
    }
  }
}
