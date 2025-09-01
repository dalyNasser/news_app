
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/cubit_controller/home_cubit.dart';
import 'package:news_app/controller/cubit_controller/state_controller.dart';
import 'package:news_app/controller/theme_controller/theme_cubit.dart';
import 'package:news_app/core/app_color.dart';
import 'package:news_app/core/app_route.dart';
import 'package:news_app/core/app_string.dart';
import 'package:news_app/model/news_details_model.dart';
import 'package:news_app/screen/detail/news_card_widget.dart';
import 'package:news_app/screen/home/widget/category_card_widget.dart';
import 'package:news_app/screen/home/widget/drawer_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
 ;

    var theme = Theme.of(context).textTheme;
    return BlocProvider(
      create: (BuildContext context)=>HomeCubit(),
      child: BlocBuilder<HomeCubit,HomeState>(
        builder: (BuildContext context, state) {  return Scaffold(
          appBar: AppBar(
            title:  Text( context.read<HomeCubit>().categorySelected==null?AppString.home: context.read<HomeCubit>().categorySelected!),
            actions: [
              IconButton(onPressed: () {
                Navigator.pushNamed(context, AppRoute.search);
              }, icon: const Icon(Icons.search_rounded))
            ],
          ),
          drawer: Drawer(
            child: DrawerWidget(),
          ),
          body: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child:context.read<HomeCubit>().categorySelected==null? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppString.greet,
                    style: theme.headlineMedium,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return CategoryCardWidget(
                        categoryModel:context.read<HomeCubit>().categoryList[index],
                        index: index,
                        onTap:context.read<HomeCubit>().getCatID,
                      );
                    },
                    separatorBuilder: (context, index) => const SizedBox(
                      height: 25,
                    ),
                    itemCount:  context.read<HomeCubit>().categoryList.length,
                  ),
                ],
              ):
              Column(
                children: [
                  context.read<HomeCubit>().sources.isEmpty?
                      const CircularProgressIndicator():
                       DefaultTabController(
                           length:context.read<HomeCubit>().sources.length,
                           initialIndex: context.read<HomeCubit>().currentIndex,
                           child: TabBar(
                               onTap: (index){
                                 context.read<HomeCubit>().changeIndexOfTab(index);
                               },
                               unselectedLabelStyle: theme.labelMedium,
                               unselectedLabelColor: null,
                               dividerHeight: 0,
                               indicatorColor: AppColors.lightFontColor,
                               tabAlignment: TabAlignment.start,
                               labelPadding: const EdgeInsets.symmetric(vertical: 8,horizontal: 16),
                               labelStyle: theme.titleSmall,

                               isScrollable: true,
                               tabs:context.read<HomeCubit>().sources.map((element) {
                                 return Text(
                                   element.name,
                                 );
                               }).toList())),
                  context.read<HomeCubit>().sources.isNotEmpty?
                  const NewsCardWidget( ):const CircularProgressIndicator()



                ],
            ),
          ),
        ),);}
      ),
    );
  }

}


