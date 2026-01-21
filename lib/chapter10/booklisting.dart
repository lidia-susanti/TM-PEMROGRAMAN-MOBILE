import 'package:flutter/material.dart';

class BookListing extends StatelessWidget {
  const BookListing({super.key});

  Widget _buildBookCard({
    required String title,
    required String authors,
  }) {
    return Card( // ⬅️ TANPA property manual
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text("Author(s): $authors"),
        trailing: CircleAvatar(
          radius: 42,
          backgroundColor: Colors.grey.shade300,
          child: Image.asset(
            "assets/images/book_icon.png",
            width: 56,
            height: 56,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        _BookItem(
          title: "Book Title",
          authors: "Author1, Author2",
        ),
        _BookItem(
          title: "Book Title 2",
          authors: "Author1",
        ),
      ],
    );
  }
}

class _BookItem extends StatelessWidget {
  final String title;
  final String authors;

  const _BookItem({
    required this.title,
    required this.authors,
  });

  @override
  Widget build(BuildContext context) {
    return BookListing()._buildBookCard(
      title: title,
      authors: authors,
    );
  }
}
