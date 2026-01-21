import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../chapter10/themes.dart'; // optional
import 'bookmodel.dart';
import 'booktile.dart';
import 'books_bloc.dart';
import 'books_event.dart';
import 'books_state.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => BooksBloc()..add(const LoadBooks()),
      child: const BooksApp13Part2(),
    ),
  );
}

class BooksApp13Part2 extends StatelessWidget {
  const BooksApp13Part2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // kalau mau. kalau error, ganti ThemeData()
      home: const BooksHome(),
    );
  }
}

class BooksHome extends StatelessWidget {
  const BooksHome({super.key});

  Book _newBook(int n) {
    return Book(title: "New Book $n", authors: const ["New Author"]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Books Listing"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // tambah buku baru
              final state = context.read<BooksBloc>().state;
              final count = (state is BooksLoaded) ? state.books.length : 0;
              context.read<BooksBloc>().add(AddBook(_newBook(count + 1)));
            },
          )
        ],
      ),
      body: BlocBuilder<BooksBloc, BooksState>(
        builder: (context, state) {
          if (state is BooksInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is BooksLoaded) {
            return ListView.builder(
              itemCount: state.books.length,
              itemBuilder: (context, index) {
                final book = state.books[index];
                return BookTile(
                  book: book,
                  onDelete: () {
                    context.read<BooksBloc>().add(DeleteBook(book));
                  },
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}