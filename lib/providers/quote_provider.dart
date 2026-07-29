import 'package:flutter/material.dart';

import '../models/quote_model.dart';
import '../services/api_service.dart';

class QuoteProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  QuoteModel? quote;

  bool loading = false;

  String? error;

  Future<void> fetchQuote() async {
    try {
      loading = true;

      error = null;

      notifyListeners();

      final data = await _apiService.getDailyQuote();

      quote = QuoteModel.fromJson(data);

      loading = false;

      notifyListeners();
    } catch (e) {
      loading = false;

      error = e.toString();

      notifyListeners();
    }
  }
}
