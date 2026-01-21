import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/book_model.dart';

class DetailsScreen extends StatelessWidget {
  final BookModel book;
  const DetailsScreen({super.key, required this.book});

  Future<void> _open(String url) async {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return;

    final uri = Uri.tryParse(trimmed);
    if (uri == null) return;

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final authors = book.authors.isEmpty ? "-" : book.authors.join(", ");
    final cover = book.largeImage.trim().isNotEmpty
        ? book.largeImage
        : book.thumbnail;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          book.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER CARD
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // COVER LEFT
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 110,
                        height: 150,
                        color: Colors.black12,
                        child: cover.trim().isEmpty
                            ? const Icon(Icons.book, size: 40)
                            : Image.network(
    cover,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return const Center(child: Icon(Icons.book, size: 40));
    },
  ), 
                      ),
                    ),
                    const SizedBox(width: 14),

                    // INFO
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (book.subtitle.trim().isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              book.subtitle,
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          Text("Authors:\n$authors"),
                          const SizedBox(height: 8),
                          Text("Publisher: ${book.publisher}"),
                          Text("Date: ${book.publishedDate}"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // BUTTONS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _open(book.previewLink),
                    icon: const Icon(Icons.menu_book),
                    label: const Text("Read Sample"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _open(book.infoLink),
                    icon: const Icon(Icons.shopping_cart_outlined),
                    label: const Text("Buy Now"),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            const Text(
              "Description",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Text(
              book.description.isEmpty ? "-" : book.description,
              style: const TextStyle(height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}