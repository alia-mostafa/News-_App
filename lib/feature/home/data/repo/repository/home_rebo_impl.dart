import 'package:news_app/feature/home/data/api/get_art.dart';
import 'package:news_app/feature/home/data/model/article_model.dart';
import 'package:news_app/feature/home/data/repo/data_source/home_data_impl.dart';
import 'package:news_app/feature/home/data/repo/data_source/home_data_source_contra.dart';
import 'package:news_app/feature/home/data/repo/repository/home_rebo_contra.dart';

 class HomeRepoImpl implements HomeRepoContra {
  final HomeDataSourceContra _dataSource;

  HomeRepoImpl(this._dataSource);

  @override
  Future<NetworkResult<List<ArticleModel>>> getArticles() {
    return _dataSource.getArticles();
  }
}
HomeRepoContra injectableHomeRepo() => HomeRepoImpl(injectableHomeDataSource());