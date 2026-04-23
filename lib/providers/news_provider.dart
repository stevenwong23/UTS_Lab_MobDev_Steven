import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  List<Article> articles = [];
  List<Article> filtered = [];

  bool isLoading = false;
  bool isOffline = false;
  String error = '';
  String selectedCategory = 'All';

 final List<String> categories = const [
  'All',
  'general',
  'world',
  'nation',
  'business',
  'technology',
  'entertainment',
  'sports',
  'science',
  'health',
];

  Future<void> getNews() async {
    _setLoading(true);

    try {
      final result = await ApiService().fetchNews();

      articles = result;
      filtered = result;

      await _saveCache(result);
      isOffline = false;

    } on SocketException {
      isOffline = true;
      await _loadCache();

    } catch (e) {
      isOffline = true;
      error = e.toString();
      await _loadCache();
    }

    _setLoading(false);
  }

  Future<void> _saveCache(List<Article> data) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonData = jsonEncode(data.map((e) => e.toJson()).toList());
    await prefs.setString('cache', jsonData);
  }

  Future<void> _loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    final cache = prefs.getString('cache');

    if (cache == null) {
      articles = [];
      filtered = [];
      return;
    }

    try {
      final decoded = jsonDecode(cache);

      if (decoded is List) {
        articles = decoded
            .whereType<Map<String, dynamic>>()
            .map(Article.fromJson)
            .toList();

        filtered = articles;
      }
    } catch (e) {
      print("❌ Cache error: $e");
      articles = [];
      filtered = [];
    }
  }

  void search(String query) {
    _applyFilter(searchQuery: query);
  }

  void filterByCategory(String category) {
    selectedCategory = category;
    _applyFilter();
  }

  void _applyFilter({String searchQuery = ''}) {
    final query = searchQuery.toLowerCase();
    final category = selectedCategory.toLowerCase();

    filtered = articles.where((article) {
      final matchSearch = query.isEmpty ||
          article.title.toLowerCase().contains(query);

      final matchCategory = selectedCategory == 'All' ||
          article.title.toLowerCase().contains(category) ||
          article.description.toLowerCase().contains(category);

      return matchSearch && matchCategory;
    }).toList();

    notifyListeners();
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}