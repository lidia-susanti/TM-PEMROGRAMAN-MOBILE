import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'books_bloc.dart';

class BooksListing12 extends StatelessWidget {
  const BooksListing12({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BooksCubit, BooksState>(
      builder: (context, state) {
        if (state is BooksInitial) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is BooksLoaded) {
          return ListView.builder(
            padding: const EdgeInsets.only(top: 8),
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              final book = state.books[index];
              final authors = book.authors.join(", ");

              return Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                  child: Row(
                    children: [
                      // ================= TEXT =================
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Author(s): $authors",
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 16),

                      // ================= ICON =================
                      Container(
                        width: 80,
                        height: 80,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.teal.withOpacity(0.25),
                        ),
                        child: Image.asset(
                          "assets/images/book_icon.png",
                          width: 56,
                          height: 56,
                          fit: BoxFit.contain, // jangan cover
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}