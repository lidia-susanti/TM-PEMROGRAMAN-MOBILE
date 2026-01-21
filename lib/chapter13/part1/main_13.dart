import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'books_bloc.dart';
import 'books_event.dart';
import 'books_state.dart';
import 'booktile.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => BooksBloc()..add(const LoadBooks()),
      child: const BooksApp13(),
    ),
  );
}

class BooksApp13 extends StatelessWidget {
  const BooksApp13({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F0FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
      home: const BooksHome13(),
    );
  }
}

class BooksHome13 extends StatelessWidget {
  const BooksHome13({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Books Listing")),
      body: BlocBuilder<BooksBloc, BooksState>(
        builder: (context, state) {
          if (state is BooksLoading || state is BooksInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BooksLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.only(top: 8),
              itemCount: state.books.length,
              itemBuilder: (context, index) {
                return BookTile(book: state.books[index]);
              },
            );
          }

          if (state is BooksError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}