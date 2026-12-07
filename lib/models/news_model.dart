class Articles {
  final String author;
  final String title;
  final String description;
  final String urlToImage;
  final String publishedAt;
  final String content;

  Articles({
    required this.author,
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });
}

class NewsModel {
  final List<Articles> articles;
  NewsModel({required this.articles});
  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      articles: json['articles']
          .map<Articles>(
            (e) => Articles(
              author: e['author'] ?? '',
              title: e['title'] ?? '',
              description: e['description'] ?? '',
              urlToImage: e['urlToImage'] ?? '',
              publishedAt: e['publishedAt'] ?? '',
              content: e['content'] ?? '',
            ),
          )
          .toList(),
    );
  }
}
