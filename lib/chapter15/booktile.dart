import 'package:flutter/material.dart';
import 'book.dart';

class BookTile extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const BookTile({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final authors = book.authors.join(", ");

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        title: Text(
          book.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Author(s): $authors"),
        trailing: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.teal.withOpacity(0.2),
          child: Image.asset(
            "assets/images/book_icon.png",
            width: 36,
            height: 36,
            fit: BoxFit.contain,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}