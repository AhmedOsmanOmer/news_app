import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/article_model.dart';
import '../repository/news_repository.dart';

part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  final NewsRepository _repository;
  String _currentCategory = 'general';

  NewsCubit(this._repository) : super(NewsInitial());

  Future<void> loadNews({String category = 'general'}) async {
    _currentCategory = category;
    emit(NewsLoading());
    try {
      final articles = await _repository.getTopHeadlines(category: category);
      emit(NewsLoaded(articles: articles, category: category));
    } catch (e) {
      emit(NewsError('Failed to load news. Please check your connection.'));
    }
  }

  Future<void> searchNews(String query) async {
    if (query.trim().isEmpty) {
      loadNews(category: _currentCategory);
      return;
    }
    emit(NewsLoading());
    try {
      final articles = await _repository.searchNews(query);
      emit(NewsLoaded(articles: articles, category: 'search'));
    } catch (e) {
      emit(NewsError('Search failed. Please try again.'));
    }
  }
}
