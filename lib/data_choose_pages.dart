import 'package:flutter/cupertino.dart';
import 'package:untitled1/product_app/screen/products_home_screen.dart';
import 'coins_app/screen/coins_screen.dart';
import 'news_app/screens/news_home_screen.dart';

class DataChoosePages {
  final Widget screen;

  final String name;
  final String image;

  DataChoosePages({
    required this.screen,
    required this.name,
    required this.image,
  });
}

List<DataChoosePages> data = [
  DataChoosePages(
    screen: NewsHomeScreen(),
    name: "News App",
    image: "https://images.pexels.com/photos/3944454/pexels-photo-3944454.jpeg",
  ),
  DataChoosePages(
    screen: CoinsScreen(),

    name: "Coins App",
    image: "https://images.pexels.com/photos/5980866/pexels-photo-5980866.jpeg",
  ),
  DataChoosePages(
    screen: ProductsHomeScreen(),
    name: "Product App",
    image: "https://images.pexels.com/photos/2610817/pexels-photo-2610817.jpeg",
  ),
];
