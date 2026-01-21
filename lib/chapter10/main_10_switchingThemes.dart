import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'themes_notifier.dart';
import 'booklisting.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemesNotifier(),
      child: const ThemeSwitcherApp(),
    ),
  );
}

class ThemeSwitcherApp extends StatelessWidget {
  const ThemeSwitcherApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = context.watch<ThemesNotifier>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themeNotifier.currentTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Books Listing"),
          actions: [
            DropdownButtonHideUnderline(
              child: DropdownButton<AppThemes>(
                value: themeNotifier.current,
                icon: const Icon(Icons.palette, color: Colors.white),
                dropdownColor: Colors.white,
                style: const TextStyle(color: Colors.black), // isi dropdown
                onChanged: (value) {
                  if (value != null) themeNotifier.changeTheme(value);
                },
                items: const [
                  DropdownMenuItem(
                    value: AppThemes.light,
                    child: Text("Light"),
                  ),
                  DropdownMenuItem(
                    value: AppThemes.dark,
                    child: Text("Dark"),
                  ),
                  DropdownMenuItem(
                    value: AppThemes.turquoise,
                    child: Text("Turquoise"),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
          ],
        ),
        body: const BookListing(),
      ),
    );
  }
}
