import 'package:flutter/material.dart';
import '../models/book_model.dart';

class BookTile extends StatelessWidget {
  final BookModel book;
  final VoidCallback onTap;

  const BookTile({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final authors = book.authors.isEmpty ? "-" : book.authors.join(", ");
    final thumb = book.thumbnail.trim();

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TEXT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (book.subtitle.trim().isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        book.subtitle,
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          color: Colors.black54,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      "Author(s): $authors",
                      style: const TextStyle(color: Colors.black54),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // COVER (kanan)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 70,
                  height: 90,
                  color: Colors.black12,
                  child: thumb.isEmpty
                      ? const Icon(Icons.book, size: 30)
                      : Image.network(
                          thumb,
                          fit: BoxFit.cover,
                          // ✅ FIX: harus ada parameter (ctx, error, stack)
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(child: Icon(Icons.book));
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}