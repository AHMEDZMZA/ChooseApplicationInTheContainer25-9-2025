import 'package:dio/dio.dart';
import '../coins_app/model/coins_model.dart';
import '../news_app/model/article.dart';
import '../product_app/model/products_model.dart';

class ApiService {
  Dio dio = Dio();

  /// Get Product From Server
  getProduct() async {
    Response response = await dio.get('https://fakestoreapi.com/products');
    List<dynamic> data = response.data;
    List<ProductsModel> products = [];
    for (var item in data) {
      products.add(ProductsModel.fromJson(jsonProducts: item));
    }
    return products;
  }

  ///-----------------------------------------------------------------------------
  /// Get Coins From Server
  Future<List<CoinsModel>> getCoins() async {
    Response response = await dio.get(
      "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&page=1&price_change_percentage=24h",
    );
    List<dynamic> json = response.data;
    List<CoinsModel> coins = [];
    for (var item in json) {
      coins.add(CoinsModel.fromJson(jsonCoins: item));
    }
    return coins;
  }

  ///-----------------------------------------------------------------------------
  /// Get News From Server
  Future<List<ArticleModel>> getNews({required String value}) async {
    Response response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=$value&apiKey=b051929dddce440594270b6a4611cff0",
    );
    Map<String, dynamic> json = response.data;
    List<ArticleModel> article = [];
    for (var item in json["articles"]) {
      article.add(ArticleModel.fromJson(jsonArticle: item));
    }
    return article;
  }
}
