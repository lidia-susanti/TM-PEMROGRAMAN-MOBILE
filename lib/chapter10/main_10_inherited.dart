import 'package:flutter/material.dart';
import 'booklisting.dart';
import 'themes.dart';

class ThemeSwitcher extends InheritedWidget {
  final ThemeData themeData;
  final VoidCallback switchTheme;

  const ThemeSwitcher({
    super.key,
    required this.themeData,
    required this.switchTheme,
    required Widget child,
  }) : super(child: child);

  static ThemeSwitcher of(BuildContext context) {
    final ThemeSwitcher? result =
        context.dependOnInheritedWidgetOfExactType<ThemeSwitcher>();
    assert(result != null, 'No ThemeSwitcher found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(ThemeSwitcher oldWidget) {
    return themeData != oldWidget.themeData;
  }
}

class BooksInheritedApp extends StatefulWidget {
  const BooksInheritedApp({super.key});

  @override
  State<BooksInheritedApp> createState() => _BooksInheritedAppState();
}

class _BooksInheritedAppState extends State<BooksInheritedApp> {
  bool isDark = false;

  void switchTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ThemeSwitcher(
      themeData: isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
      switchTheme: switchTheme,
      child: Builder(
        builder: (context) {
          final themeSwitcher = ThemeSwitcher.of(context);

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: themeSwitcher.themeData,
            home: Scaffold(
              appBar: AppBar(
                title: const Text("Books Listing"),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.all_inclusive), // ∞ seperti buku
                    onPressed: themeSwitcher.switchTheme,
                  ),
                ],
              ),
              body: const BookListing(),
            ),
          );
        },
      ),
    );
  }
}

void main() => runApp(const BooksInheritedApp());
