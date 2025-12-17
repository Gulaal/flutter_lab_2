import 'dart:convert';

import 'package:music_randomizer/models/quote_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

enum RandomState { idle, loading, error, success }

class RandomizeController extends ChangeNotifier {
  QuoteModel? model;
  RandomState state = RandomState.idle;

  Future<void> getRandomQuote() async {
    state = RandomState.loading;
    model = null;
    notifyListeners();
    try {
      model = await _requestQuote();

      state = RandomState.success;
      notifyListeners();
      
      _saveQuote(model!);
    } catch (e) {
      state = RandomState.error;
      notifyListeners();
    }
  }

  /*
  GET
  */
  /// Служит для получения каких-либо данных
  /// Параметры передаются в url (query-параметры)
  /// https://vk.com/user?id=1&surname="Volkov"

  /*
  POST
  */
  /// Служит для создания/изменения каких-либо данных
  /// Параметры передаются в теле (body)
  /// https://vk.com/createUser
  /// body:
  /// {
  /// "name": "Makar",
  /// "last_activity": "never",
  /// }

  Future<QuoteModel> _requestQuote() async {
    try {
      final response = await http.get(
        Uri.parse('http://cats.semonz.ru/'),
      );

      if (response.statusCode != 200) {
        throw Exception(response.body);
      }

      final jsonData = json.decode(utf8.decode(response.bodyBytes));

      return QuoteModel.fromJson(jsonData);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _saveQuote(QuoteModel model) async {
    final sp = await SharedPreferences.getInstance();
    final oldQuotes = sp.getStringList(model.data) ?? [];

    if (!oldQuotes.contains(model.data)) {
      oldQuotes.add(model.data);
    }

    await sp.setStringList(model.data, oldQuotes);
  }
}
