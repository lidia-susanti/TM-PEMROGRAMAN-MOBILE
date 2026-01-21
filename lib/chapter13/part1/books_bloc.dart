import 'package:flutter_bloc/flutter_bloc.dart';
import 'books_event.dart';
import 'books_state.dart';

class BooksBloc extends Bloc<BooksEvent, BooksState> {
  BooksBloc() : super(const BooksInitial()) {
    on<LoadBooks>(_onLoadBooks);
  }

  Future<void> _onLoadBooks(LoadBooks event, Emitter<BooksState> emit) async {
    emit(const BooksLoading());

    // demo data (sama seperti chapter sebelumnya)
    final books = <Book>[
      const Book(title: "Book Title", authors: ["Author1", "Author2"]),
      const Book(title: "Book Title 2", authors: ["Author1"]),
    ];

    emit(BooksLoaded(books));
  }
}