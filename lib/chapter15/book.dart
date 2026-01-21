class Book {
  final String title;
  final List<String> authors;

  const Book({
    required this.title,
    required this.authors,
  });
}

const demoBooks15 = <Book>[
  Book(title: "Book Title", authors: ["Author1", "Author2"]),
  Book(title: "Book Title 2", authors: ["Author1"]),
];