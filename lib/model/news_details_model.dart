class news_details_model {
  final String status;
  final int totalResults;
  final List<Articals> articles;

  news_details_model(
      {required this.status,
      required this.totalResults,
      required this.articles});
  factory news_details_model.formJson(Map<String, dynamic> data) {
    return news_details_model(
        status: data['status'],
        totalResults: data['totalResults'],
        articles: (data['articles'] as List)
            .map((element) => Articals.fromJson(element))
            .toList());
  }
}

class Articals {
  final Source source;
  final String? author;
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final String? content;

  Articals(
      {required this.source,
      required this.author,
      required this.title,
      required this.description,
      required this.url,
      required this.urlToImage,
      required this.publishedAt,
      required this.content});
  factory Articals.fromJson(Map<String, dynamic> data) {
    return Articals(
        source: Source.fromJson(data['source']),
        author: data['author'],
        title: data['title'],
        description: data['description'],
        url: data['url'],
        urlToImage: data['urlToImage'],
        publishedAt: data['publishedAt'],
        content: data['content']);
  }
}

class Source {
  final String? id;
  final String name;

  Source({this.id, required this.name});
  factory Source.fromJson(Map<String,dynamic> data){return Source(id:data['id'],name: data['name']);}
}
