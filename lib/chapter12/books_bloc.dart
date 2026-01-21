import 'package:flutter_bloc/flutter_bloc.dart';

class Book {
  final String title;
  final List<String> authors;

  Book({required this.title, required this.authors});
}

List<Book> demoBooks() {
  return [
    Book(title: "Book Title", authors: ["Author1", "Author2"]),
    Book(title: "Book Title 2", authors: ["Author1"]),
  ];
}

// --- State
abstract class BooksState {}

class BooksInitial extends BooksState {}

class BooksLoaded extends BooksState {
  final List<Book> books;
  BooksLoaded(this.books);
}

// --- Cubit (lebih simpel untuk Chapter 12)
class BooksCubit extends Cubit<BooksState> {
  BooksCubit() : super(BooksInitial());

  void loadBooks() {
    emit(BooksLoaded(demoBooks()));
  }
}