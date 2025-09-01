import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/app_color.dart';
import 'package:news_app/core/app_string.dart';
import 'package:news_app/model/category_model.dart';

class CategoryCardWidget extends StatelessWidget {
  const CategoryCardWidget(
      {super.key,
      required this.categoryModel,
      required this.index,
      required this.onTap});
  final CategoryModel categoryModel;
  final int index;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).textTheme;

    return Container(
      height: 198,
      alignment: index % 2 == 0 ? Alignment.bottomRight : Alignment.bottomLeft,
      decoration: BoxDecoration(
        border: Border.all(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black,
            ),
          borderRadius: BorderRadius.circular(24),
          image: DecorationImage(image: AssetImage(categoryModel.catImg))),
      child: Bounce(
        onTap:(){onTap(categoryModel);},
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white54,
            borderRadius: BorderRadius.circular(84),
          ),
          child: Directionality(
            textDirection:
                index % 2 == 0 ? TextDirection.ltr : TextDirection.rtl,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    AppString.view,
                    style: theme.headlineMedium,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                CircleAvatar(
                  backgroundColor: AppColors.lightBackground,
                  radius: 25,
                  child: const Icon(Icons.arrow_forward_ios_rounded),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
