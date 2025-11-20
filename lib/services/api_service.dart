import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart'; // Relative import aman

class ApiService {
  final String apiKey = "5d9b65088b8941c48a11de5adffca72b";
  final String baseUrl = "https://newsapi.org/v2";

  Future<List<Article>> getTopHeadlines({String category = 'general'}) async {
    final url = "$baseUrl/top-headlines?country=us&category=$category&apiKey=$apiKey";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      Map<String, dynamic> json = jsonDecode(response.body);
      List<dynamic> body = json['articles'];
      List<Article> articles = body.map((dynamic item) => Article.fromJson(item)).toList();
      return articles;
    } else {
      throw Exception('Gagal memuat berita');
    }
  }

  Future<List<Article>> searchNews(String query) async {
    final url = "$baseUrl/everything?q=$query&apiKey=$apiKey";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      Map<String, dynamic> json = jsonDecode(response.body);
      List<dynamic> body = json['articles'];
      List<Article> articles = body.map((dynamic item) => Article.fromJson(item)).toList();
      return articles;
    } else {
      throw Exception('Gagal mencari berita');
    }
  }
}