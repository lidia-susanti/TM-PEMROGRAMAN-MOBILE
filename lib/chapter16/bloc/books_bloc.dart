import 'package:flutter_bloc/flutter_bloc.dart';
import 'books_event.dart';
import 'books_state.dart';
import '../data/books_api.dart';

class BooksBloc extends Bloc<BooksEvent, BooksState> {
  final BooksApi api;

  BooksBloc({required this.api}) : super(BooksInitial()) {
    on<FetchBooks>((event, emit) async {
      emit(BooksLoading());
      try {
        final books = await api.fetchBooks(query: event.query);
        emit(BooksLoaded(books));
      } catch (e) {
        emit(BooksError(e.toString()));
      }
    });
  }
}