import 'dart:convert';
import 'package:flutter/services.dart';

class GetData {
  static List quotes = [];

  static Future<void> loadQuotes() async {
    String data = await rootBundle.loadString('assets/qoutes/qoutes.json');
    quotes = json.decode(data);
  }
}
