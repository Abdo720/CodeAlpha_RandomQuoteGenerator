import 'package:flutter/material.dart';
import 'package:random_quote_generator/core/cache/reference.dart';
import 'package:random_quote_generator/features/HomeScreen/Data/getData/getData.dart';
import 'package:random_quote_generator/features/HomeScreen/Screen/Ui/HomePage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init(); 
  await GetData.loadQuotes(); 
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(), 
      debugShowCheckedModeBanner: false,
    );
  }
}
