import 'package:equatable/equatable.dart';
import 'bookmodel.dart';

abstract class BooksEvent extends Equatable {
  const BooksEvent();

  @override
  List<Object?> get props => [];
}

class LoadBooks extends BooksEvent {
  const LoadBooks();
}

class AddBook extends BooksEvent {
  final Book book;
  const AddBook(this.book);

  @override
  List<Object?> get props => [book];
}

class DeleteBook extends BooksEvent {
  final Book book;
  const DeleteBook(this.book);

  @override
  List<Object?> get props => [book];
}