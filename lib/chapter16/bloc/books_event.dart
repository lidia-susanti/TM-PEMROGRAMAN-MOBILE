import 'package:equatable/equatable.dart';

abstract class BooksEvent extends Equatable {
  const BooksEvent();
  @override
  List<Object?> get props => [];
}

class FetchBooks extends BooksEvent {
  final String query;
  const FetchBooks({this.query = "python"});

  @override
  List<Object?> get props => [query];
}