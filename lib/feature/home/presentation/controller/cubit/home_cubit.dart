import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:news_app/feature/home/data/api/get_art.dart';
import 'package:news_app/feature/home/data/model/article_model.dart';
import 'package:news_app/feature/home/data/repo/repository/home_rebo_contra.dart';

part 'home_state.dart';
class HomeCubit extends Cubit<HomeState> {
  final HomeRepoContra homeRepoContra;

  HomeCubit(this.homeRepoContra) : super(HomeInitial());

  List<Articles> articles = [];

  Future<void> getArticles() async {
    emit(GetArticleLoading());

    final result = await homeRepoContra.getArticles();

    switch (result) {
      case NetworkSuccess<ArticleModel> success:
        articles = success.data.articles ?? [];
        emit(GetArticleSuccess(articles));
      case NetworkError<ArticleModel>(:final message):
        emit(GetArticleError(message ?? "Unknown error"));
      case NetworkSuccess<List<ArticleModel>>():
        // TODO: Handle this case.
      
      case NetworkError<List<ArticleModel>>(:final message):
        // TODO: Handle this case.
        
    }
  }
}

