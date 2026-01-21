import 'package:equatable/equatable.dart';
import 'bookmodel.dart';

abstract class BooksState extends Equatable {
  const BooksState();

  @override
  List<Object?> get props => [];
}

class BooksInitial extends BooksState {
  const BooksInitial();
}

class BooksLoaded extends BooksState {
  final List<Book> books;
  const BooksLoaded(this.books);

  @override
  List<Object?> get props => [books];
}