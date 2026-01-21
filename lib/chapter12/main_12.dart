import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../chapter10/themes.dart'; // kalau mau pakai AppTheme kamu
import 'books_bloc.dart';
import 'booklisting_12.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => BooksCubit()..loadBooks(),
      child: const BooksApp12(),
    ),
  );
}

class BooksApp12 extends StatelessWidget {
  const BooksApp12({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // boleh ganti sesuai kebutuhan
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Books Listing"),
        ),
        body: const BooksListing12(),
      ),
    );
  }
}