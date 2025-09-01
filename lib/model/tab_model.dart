class SourceData {
  final String status;
  final List<SourceListData> sourcesList;

  SourceData({
    required this.status,
    required this.sourcesList,
  });
  factory SourceData.fromJson(Map<String, dynamic> data) {
    return SourceData(
      status: data['status'],
      sourcesList: (data['sources' ] as List)
          .map((element) { return SourceListData.fromJson(element);}).toList(),
    );
  }
}

class SourceListData {
  final String id;
  final String name;
  final String description;
  final String url;
  final String category;
  final String language;
  final String country;

  SourceListData({
    required this.id,
    required this.name,
    required this.description,
    required this.url,
    required this.category,
    required this.language,
    required this.country,
  });
  factory SourceListData.fromJson(Map<String, dynamic> data) {
    return SourceListData(
        id: data['id'],
        name: data['name'],
        description: data['description'],
        url: data['url'],
        category: data['category'],
        language: data['language'],
        country: data['country']);
  }
}
