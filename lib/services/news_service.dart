import "package:dio/dio.dart";

class NewsService {
  final dio = Dio();
  String apiKey = 'a27dd1317025420ea2f0c66fcffb8d37';
  String baseUrl = 'https://newsapi.org/v2/top-headlines';
  Future<List<dynamic>> getNews(String categoryName) async {
    try {
      Response response = await dio.get(
        '$baseUrl?apiKey=$apiKey&language=en&category=$categoryName',
      );
      return response.data['articles'];
    } catch (e) {
      print('Error:$e');
    }
    return [];
  }
}
