import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/cubit_controller/home_cubit.dart';
import 'package:news_app/controller/cubit_controller/state_controller.dart';
import 'package:news_app/controller/theme_controller/theme_cubit.dart';
import 'package:news_app/core/app_string.dart';
import 'package:news_app/model/news_details_model.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsCardWidget extends StatelessWidget {
  const NewsCardWidget(
      {super.key,
     });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).textTheme;
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (context.read<HomeCubit>().ExpError != null) {
          return Center(
            child: Text(context.read<HomeCubit>().ExpError!),
          );
        }

        return context.read<HomeCubit>().articalsList.isNotEmpty
            ? ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      displayBottomSheet(context, context.read<HomeCubit>().articalsList[index]);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 6, horizontal: 10),
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                      color:  context.read<ThemeCubit>().isDark()
                          ? Colors.white
                          : Colors.black,
                    ),),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CachedNetworkImage(
                            imageUrl: context
                                .read<HomeCubit>()
                                .articalsList[index]
                                .urlToImage,
                            placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                          Text(
                            context.read<HomeCubit>().articalsList[index].title,
                            style: theme.titleSmall,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  context
                                      .read<HomeCubit>()
                                      .articalsList[index]
                                      .author??'',
                                  style: theme.bodySmall,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  context
                                      .read<HomeCubit>()
                                      .articalsList[index]
                                      .publishedAt,
                                  style: theme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(
                      height: 10,
                    ),
                itemCount: context.read<HomeCubit>().articalsList.length)
            : const Center(
                child: Text('No News'),
              );
      },
    );
  }
  static displayBottomSheet(BuildContext context,Articals artical){

    showModalBottomSheet(
      isScrollControlled: true,
      scrollControlDisabledMaxHeightRatio: 100,
      useSafeArea: true,
      enableDrag: true,
      useRootNavigator: true,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(

            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color:  context.read<ThemeCubit>().isDark()
                  ? Colors.white
                  : Colors.black,
            ),),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,


            children: [
              Image.network(artical.urlToImage,height: 220,),
              SizedBox(height: 8,),
              Text(artical.description,style: Theme.of(context).textTheme.bodyMedium!.copyWith(

                color: context.read<ThemeCubit>().isDark()
                    ? Colors.black
                    : Colors.white,
              ),),
              SizedBox(height: 8,),
              TextButton(onPressed: ()async{
                await launchUrl(Uri.parse(artical.url),mode: LaunchMode.inAppWebView);
              }, child: Text(AppString.viewFullArtical),
                style: TextButton.styleFrom(backgroundColor:   context.read<ThemeCubit>().isDark()
                    ? Colors.black
                    : Colors.white,foregroundColor: context.read<ThemeCubit>().isDark()
                    ? Colors.white
                    : Colors.black,shape: StadiumBorder()),)

            ],
          ),
        );

      },
      context: context,

    );

  }

}
