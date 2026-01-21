import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';

class BooksApi {
  Future<List<BookModel>> fetchBooks({String query = "python"}) async {
    final url = Uri.parse(
      "https://www.googleapis.com/books/v1/volumes?q=$query&maxResults=20",
    );

    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception("Failed to load books (${res.statusCode})");
    }

    final data = jsonDecode(res.body);
    final items = (data['items'] as List?) ?? [];

    return items.map((e) => BookModel.fromJson(e)).toList();
  }
}