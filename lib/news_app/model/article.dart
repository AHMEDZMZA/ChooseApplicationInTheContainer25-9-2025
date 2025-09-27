class ArticleModel {
  final String? name;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  ArticleModel({
    required this.name,
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });

  factory ArticleModel.fromJson({required Map<String, dynamic> jsonArticle}) {
    return ArticleModel(
      name: jsonArticle['source']['name'],
      author: jsonArticle['author'],
      title: jsonArticle['title'],
      description: jsonArticle['description'],
      url: jsonArticle['url'],
      urlToImage: jsonArticle['urlToImage'],
      publishedAt: jsonArticle['publishedAt'],
      content: jsonArticle['content'],
    );
  }
}
