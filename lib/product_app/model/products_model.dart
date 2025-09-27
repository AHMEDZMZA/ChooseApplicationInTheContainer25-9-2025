class ProductsModel {
  final String title;
  final String description;
  final String image;
  final dynamic price;

  ProductsModel({
    required this.title,
    required this.description,
    required this.image,
    required this.price,
  });

  factory ProductsModel.fromJson({required Map<String, dynamic> jsonProducts}) {
    return ProductsModel(
      title: jsonProducts['title'],
      description: jsonProducts['description'],
      image: jsonProducts['image'],
      price: jsonProducts['price'],
    );
  }
}
