import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<bool> saveInt(int index) async {
    return await prefs.setInt('index', index);
  }

  static int? getInt(String key) {
    return prefs.getInt(key);
  }
}
