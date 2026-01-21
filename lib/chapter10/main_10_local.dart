import 'package:flutter/material.dart';
import 'themes.dart';
import 'booklisting.dart';

void main() => runApp(const LocalThemeApp());

class LocalThemeApp extends StatelessWidget {
  const LocalThemeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: const Text("Local Theme Example")),
            body: Theme(
              data: Theme.of(context).copyWith(
                cardTheme: CardThemeData(
                  color: Colors.amber.shade100,
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              child: const BookListing(),
            ),
          );
        },
      ),
    );
  }
}
