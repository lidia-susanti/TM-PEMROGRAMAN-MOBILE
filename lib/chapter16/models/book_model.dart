class BookModel {
  final String id;
  final String title;
  final String subtitle;
  final List<String> authors;

  final String thumbnail;   // untuk list
  final String largeImage;  // untuk detail

  final String description;
  final String publisher;
  final String publishedDate;
  final String previewLink;
  final String infoLink;

  BookModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.authors,
    required this.thumbnail,
    required this.largeImage,
    required this.description,
    required this.publisher,
    required this.publishedDate,
    required this.previewLink,
    required this.infoLink,
  });

  static String _fixHttps(String url) =>
      url.replaceFirst('http://', 'https://');

  // fallback cover dari ID (ini yang bikin gambar biasanya muncul)
  static String _coverFromId(String id, {int zoom = 1}) {
    return "https://books.google.com/books/content"
        "?id=$id&printsec=frontcover&img=1&zoom=$zoom&edge=curl&source=gbs_api";
  }

  factory BookModel.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] ?? '').toString();
    final v = (json['volumeInfo'] ?? {}) as Map<String, dynamic>;
    final img = (v['imageLinks'] ?? {}) as Map<String, dynamic>;

    final title = (v['title'] ?? '-').toString();
    final subtitle = (v['subtitle'] ?? '').toString();
    final authors = List<String>.from(v['authors'] ?? []);

    // ambil dari API dulu
    final thumbApi = _fixHttps((img['thumbnail'] ?? '').toString());
    final largeApi = _fixHttps(
      (img['large'] ?? img['medium'] ?? img['thumbnail'] ?? '').toString(),
    );

    // kalau kosong, pakai fallback dari ID
    final thumbFinal = thumbApi.trim().isNotEmpty ? thumbApi : _coverFromId(id, zoom: 1);
    final largeFinal = largeApi.trim().isNotEmpty ? largeApi : _coverFromId(id, zoom: 2);

    return BookModel(
      id: id,
      title: title,
      subtitle: subtitle,
      authors: authors,
      thumbnail: thumbFinal,
      largeImage: largeFinal,
      description: (v['description'] ?? '').toString(),
      publisher: (v['publisher'] ?? '-').toString(),
      publishedDate: (v['publishedDate'] ?? '-').toString(),
      previewLink: (v['previewLink'] ?? '').toString(),
      infoLink: (v['infoLink'] ?? '').toString(),
    );
  }
}