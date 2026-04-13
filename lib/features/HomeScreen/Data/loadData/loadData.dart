import 'dart:math';
import 'package:random_quote_generator/core/cache/reference.dart';

class Loaddata {
  static Future<int> getRandomIndex(int length) async {
    Random random = Random();
    int newIndex = random.nextInt(length);
    await CacheHelper.saveInt(newIndex);
    return newIndex;
  }

  static int getSavedIndex() {
    return CacheHelper.getInt('index') ?? 0;
  }
}
