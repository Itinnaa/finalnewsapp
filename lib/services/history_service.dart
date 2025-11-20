import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/article_model.dart';

class HistoryService {
  static const String _historyKey = 'reading_history';
  static const int _maxHistoryItems = 50; // Batasi jumlah history

  // Tambah artikel ke history
  static Future<void> addToHistory(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList(_historyKey) ?? [];

    // Hapus artikel jika sudah ada (untuk menghindari duplikasi)
    final String articleJson = jsonEncode(article.toJson());
    history.removeWhere((item) => item == articleJson);

    // Tambahkan di awal list
    history.insert(0, articleJson);

    // Batasi jumlah history
    if (history.length > _maxHistoryItems) {
      history = history.sublist(0, _maxHistoryItems);
    }

    await prefs.setStringList(_historyKey, history);
  }

  // Dapatkan semua history
  static Future<List<Article>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history = prefs.getStringList(_historyKey) ?? [];

    return history.map((item) {
      final Map<String, dynamic> articleMap = jsonDecode(item);
      return Article.fromMap(articleMap);
    }).toList();
  }

  // Hapus artikel dari history
  static Future<void> removeFromHistory(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history = prefs.getStringList(_historyKey) ?? [];

    final String articleJson = jsonEncode(article.toJson());
    history.remove(articleJson);

    await prefs.setStringList(_historyKey, history);
  }

  // Hapus semua history
  static Future<void> clearAllHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}