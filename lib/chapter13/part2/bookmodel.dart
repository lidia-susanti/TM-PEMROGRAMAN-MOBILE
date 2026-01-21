import 'package:equatable/equatable.dart';

class Book extends Equatable {
  final String title;
  final List<String> authors;

  const Book({
    required this.title,
    required this.authors,
  });

  @override
  List<Object?> get props => [title, authors];
}

List<Book> demoBooks() {
  return const [
    Book(title: "Book Title", authors: ["Author1", "Author2"]),
    Book(title: "Book Title 2", authors: ["Author1"]),
  ];
}