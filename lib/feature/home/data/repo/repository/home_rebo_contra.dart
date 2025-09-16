import 'package:news_app/feature/home/data/api/get_art.dart';
import 'package:news_app/feature/home/data/model/article_model.dart';
import 'package:news_app/feature/home/data/repo/data_source/home_data_source_contra.dart';

abstract class HomeRepoContra  implements HomeDataSourceContra{

  @override
  Future<NetworkResult<List<ArticleModel>>> getArticles();
}