import 'package:news_app/feature/home/data/api/get_art.dart';
import 'package:news_app/feature/home/data/model/article_model.dart';

abstract class HomeDataSourceContra {
  Future<NetworkResult<List<ArticleModel>>> getArticles();
}
