import 'package:equatable/equatable.dart';

class Book extends Equatable {
  final String title;
  final List<String> authors;

  const Book({required this.title, required this.authors});

  @override
  List<Object?> get props => [title, authors];
}

abstract class BooksState extends Equatable {
  const BooksState();

  @override
  List<Object?> get props => [];
}

class BooksInitial extends BooksState {
  const BooksInitial();
}

class BooksLoading extends BooksState {
  const BooksLoading();
}

class BooksLoaded extends BooksState {
  final List<Book> books;
  const BooksLoaded(this.books);

  @override
  List<Object?> get props => [books];
}

class BooksError extends BooksState {
  final String message;
  const BooksError(this.message);

  @override
  List<Object?> get props => [message];
}