import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class NewsRepository {
  static const String _apiKey = 'd897474cd9c846bfa5da084e1194fc7a';
  static const String _host = 'newsapi.org';

  Future<List<ArticleModel>> getTopHeadlines({String category = 'general'}) async {
    final uri = Uri.https(_host, '/v2/top-headlines', {
      'country': 'us',
      'category': category,
      'pageSize': '20',
      'apiKey': _apiKey,
    });

    final response = await http.get(uri);
    return _parseArticles(response);
  }

  Future<List<ArticleModel>> searchNews(String query) async {
    final uri = Uri.https(_host, '/v2/everything', {
      'q': query,
      'sortBy': 'publishedAt',
      'language': 'en',
      'pageSize': '20',
      'apiKey': _apiKey,
    });

    final response = await http.get(uri);
    return _parseArticles(response);
  }

  List<ArticleModel> _parseArticles(http.Response response) {
    if (response.statusCode != 200) {
      throw Exception('Failed to load news (${response.statusCode})');
    }

    final data = json.decode(response.body) as Map<String, dynamic>;

    if (data['status'] != 'ok') {
      throw Exception(data['message'] ?? 'Failed to load news');
    }

    final articles = data['articles'] as List<dynamic>;
    return articles
        .map((json) => ArticleModel.fromJson(json as Map<String, dynamic>))
        .where((a) => a.title != '[Removed]' && a.title.isNotEmpty)
        .toList();
  }
}
