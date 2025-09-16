import 'package:news_app/feature/home/data/api/api_app.dart';
import 'package:news_app/feature/home/data/api/get_art.dart';
import 'package:news_app/feature/home/data/model/article_model.dart';
import 'package:news_app/feature/home/data/repo/data_source/home_data_source_contra.dart';

class HomeDataSourceImpl implements HomeDataSourceContra {
  final ApiApp _apiApp;

  HomeDataSourceImpl(this._apiApp);

  @override
  Future<NetworkResult<List<ArticleModel>>> getArticles() => _apiApp.getArticles();
 
}
HomeDataSourceContra injectableHomeDataSource() => HomeDataSourceImpl(ApiApp.instance);
