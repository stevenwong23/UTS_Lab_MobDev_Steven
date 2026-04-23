class Article {
  final String title;
  final String description;
  final String content;
  final String image;
  final String publishedAt;
  final String source;
  final String url;

  Article({
    required this.title,
    required this.description,
    required this.content,
    required this.image,
    required this.publishedAt,
    required this.source,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      image: json['image'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      source: json['source'] != null
          ? json['source']['name'] ?? ''
          : '',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "description": description,
      "content": content,
      "image": image,
      "publishedAt": publishedAt,
      "source": source,
      "url": url,
    };
  }
}