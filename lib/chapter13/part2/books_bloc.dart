import 'package:flutter_bloc/flutter_bloc.dart';
import 'bookmodel.dart';
import 'books_event.dart';
import 'books_state.dart';

class BooksBloc extends Bloc<BooksEvent, BooksState> {
  BooksBloc() : super(const BooksInitial()) {
    on<LoadBooks>((event, emit) {
      emit(BooksLoaded(demoBooks()));
    });

    on<AddBook>((event, emit) {
      final current = state;
      if (current is BooksLoaded) {
        final updated = List<Book>.from(current.books)..insert(0, event.book);
        emit(BooksLoaded(updated));
      }
    });

    on<DeleteBook>((event, emit) {
      final current = state;
      if (current is BooksLoaded) {
        final updated = List<Book>.from(current.books)
          ..removeWhere((b) => b == event.book);
        emit(BooksLoaded(updated));
      }
    });
  }
}