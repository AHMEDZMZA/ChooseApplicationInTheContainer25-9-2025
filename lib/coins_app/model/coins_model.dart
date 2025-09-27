class CoinsModel {
  final String name;
  final String symbol;
  final String image;
  final dynamic currentPrice;
  final dynamic priceChangePercentage24h;

  CoinsModel({
    required this.name,
    required this.symbol,
    required this.image,
    required this.currentPrice,
    required this.priceChangePercentage24h,
  });

  factory CoinsModel.fromJson({required Map<String, dynamic> jsonCoins}) {
    return CoinsModel(
      name: jsonCoins['name'],
      symbol: jsonCoins['symbol'],
      image: jsonCoins['image'],
      currentPrice: jsonCoins['current_price'],
      priceChangePercentage24h: jsonCoins['price_change_percentage_24h'],
    );
  }
}
