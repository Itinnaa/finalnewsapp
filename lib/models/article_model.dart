class Article {
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final String publishedAt;
  final String? content;

  Article({
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      author: json['author'],
      title: json['title'] ?? "No Title",
      description: json['description'],
      url: json['url'] ?? "",
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'] ?? "",
      content: json['content'],
    );
  }

  // Tambahkan method untuk konversi ke Map
  Map<String, dynamic> toJson() {
    return {
      'author': author,
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt,
      'content': content,
    };
  }

  // Tambahkan factory method untuk dari Map
  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      author: map['author'],
      title: map['title'] ?? "No Title",
      description: map['description'],
      url: map['url'] ?? "",
      urlToImage: map['urlToImage'],
      publishedAt: map['publishedAt'] ?? "",
      content: map['content'],
    );
  }
}