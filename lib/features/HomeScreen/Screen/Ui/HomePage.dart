import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:random_quote_generator/core/resources/colors.dart';
import 'package:random_quote_generator/features/HomeScreen/Data/getData/getData.dart';
import 'package:random_quote_generator/features/HomeScreen/Data/loadData/loadData.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List quotes = GetData.quotes;
  int currentIndex = Loaddata.getSavedIndex();

  Future<void> showRandomQuote() async {
    int newIndex = await Loaddata.getRandomIndex(quotes.length);
    setState(() {
      currentIndex = newIndex;
    });
  }

  void copyQoute(String text) {
    Clipboard.setData(ClipboardData(text: text));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.done_rounded, color: AppColors.myWhite),
            SizedBox(width: 4),
            Text("Quote Copied"),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.myWhite,
      body: quotes.isEmpty
          ? Center(child: CircularProgressIndicator())
          : Center(
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      quotes[currentIndex]["quote"],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.myBlack,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "- ${quotes[currentIndex]["author"]}",
                      style: TextStyle(
                        color: AppColors.myGrey,
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 50),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.myGrey,
                      ),
                      onPressed: showRandomQuote,
                      child: Icon(
                        Icons.restart_alt_rounded,
                        color: AppColors.myBlack,
                        size: 30,
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      "NEW QOUTE",
                      style: TextStyle(
                        color: AppColors.myGrey,
                        fontSize: 18,
                        fontWeight: .w500,
                      ),
                    ),
                    SizedBox(height: 50),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.myGrey,
                      ),
                      onPressed: () => copyQoute(quotes[currentIndex]["quote"]),
                      child: Icon(
                        Icons.copy,
                        color: AppColors.myBlack,
                        size: 30,
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      "COPY QOUTE",
                      style: TextStyle(
                        color: AppColors.myGrey,
                        fontSize: 18,
                        fontWeight: .w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
