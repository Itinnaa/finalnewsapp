import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/article_model.dart';

class BookmarkService {
  static const String _bookmarkKey = 'bookmarks';

  // Simpan artikel ke bookmark
  static Future<void> saveBookmark(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarks = prefs.getStringList(_bookmarkKey) ?? [];

    // Cek apakah artikel sudah ada di bookmark
    final String articleJson = jsonEncode(article.toJson());
    if (!bookmarks.contains(articleJson)) {
      bookmarks.add(articleJson);
      await prefs.setStringList(_bookmarkKey, bookmarks);
    }
  }

  // Hapus artikel dari bookmark
  static Future<void> removeBookmark(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarks = prefs.getStringList(_bookmarkKey) ?? [];

    final String articleJson = jsonEncode(article.toJson());
    bookmarks.remove(articleJson);
    await prefs.setStringList(_bookmarkKey, bookmarks);
  }

  // Hapus semua bookmark
  static Future<void> clearAllBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_bookmarkKey);
  }

  // Dapatkan semua bookmark
  static Future<List<Article>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarks = prefs.getStringList(_bookmarkKey) ?? [];

    return bookmarks.map((bookmark) {
      final Map<String, dynamic> articleMap = jsonDecode(bookmark);
      return Article.fromMap(articleMap);
    }).toList();
  }

  // Dapatkan jumlah bookmark
  static Future<int> getBookmarksCount() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarks = prefs.getStringList(_bookmarkKey) ?? [];
    return bookmarks.length;
  }

  // Cek apakah artikel sudah di-bookmark
  static Future<bool> isBookmarked(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarks = prefs.getStringList(_bookmarkKey) ?? [];

    final String articleJson = jsonEncode(article.toJson());
    return bookmarks.contains(articleJson);
  }
}