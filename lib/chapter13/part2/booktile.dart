import 'package:flutter/material.dart';
import '../../chapter10/themes.dart'; // kalau kamu sudah punya AppTheme
import 'bookmodel.dart';

class BookTile extends StatelessWidget {
  final Book book;
  final VoidCallback? onDelete;

  const BookTile({
    super.key,
    required this.book,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final authors = book.authors.join(", ");

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        title: Text(
          book.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Author(s): $authors"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ICON BULAT
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.teal,
              child: ClipOval(
                child: Image.asset(
                  "assets/images/book_icon.png",
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 10),

            // DELETE
            IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}