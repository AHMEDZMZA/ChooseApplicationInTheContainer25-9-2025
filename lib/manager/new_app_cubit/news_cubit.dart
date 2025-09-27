import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../news_app/model/article.dart';
import '../../service/api_service.dart';

part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  ApiService apiServices = ApiService();
  List<ArticleModel> article = [];
  String currentCategory = "General";

  NewsCubit() : super(NewsInitial());

  getArticle({required String value}) async {
    emit(NewsLoading());
    try {
      article = await apiServices.getNews(value: value);
      currentCategory = value;
      emit(NewsSuccessState(article: article));
    } catch (e) {
      emit(NewsErrorState(message: e.toString()));
    }
  }
}
