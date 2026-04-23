import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class ApiService {
  final String url =
      "https://gnews.io/api/v4/top-headlines?token=55545134c514681702348fb053c0acf9&lang=en";

  Future<List<Article>> fetchNews() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List articles = data['articles'] ?? [];

      return articles
          .map((e) => Article.fromJson(e))
          .toList();
    } else {
      throw Exception("API Error");
    }
  }
}