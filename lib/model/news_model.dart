class NewsModel {
  final String? image;
  final String? title;
  final String? categoryName;
  final String? url;
  NewsModel({
    required this.image,
    this.title,
    this.categoryName,
    required this.url,
  });
  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      image: json['urlToImage'],
      title: json['title'],
      categoryName: '',
      url: json['url'],
    );
  }
}
