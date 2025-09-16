import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/feature/home/data/api/get_art.dart';
import 'package:news_app/feature/home/data/model/article_model.dart';

class ApiApp {
  ApiApp._();

  static ApiApp? _instance;

  static ApiApp get instance => _instance ??= ApiApp._();

  Future<NetworkResult<List<ArticleModel>>> getArticles() async {
    try {
      Uri url = Uri.https("newsapi.org", "/v2/everything", {
        "q": "bitcoin",
        "apiKey": "05177a5fe59543b59ee5a1f09e5ea102",
      });

      var response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final List articlesJson = json['articles'];
        final articles =
            articlesJson.map((e) => ArticleModel.fromJson(e)).toList();

        return NetworkSuccess<List<ArticleModel>>(articles);
      } else {
        return NetworkError<List<ArticleModel>>(
            "Error: ${response.statusCode} ${response.reasonPhrase}");
      }
    } catch (e) {
      return NetworkError<List<ArticleModel>>(e.toString());
    }
  }
}
