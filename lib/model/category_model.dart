import 'package:news_app/core/app_asset.dart';
import 'package:news_app/core/app_string.dart';

class CategoryModel {
  final String categoryId;
  final String categoryName;
  final String catImg;

  CategoryModel(
      {required this.categoryId,
      required this.categoryName,
      required this.catImg});
}
