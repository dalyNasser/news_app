import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/cubit_controller/home_cubit.dart';
import 'package:news_app/controller/cubit_controller/state_controller.dart';
import 'package:news_app/controller/search_controller/search_cubit.dart';
import 'package:news_app/controller/search_controller/search_state.dart';
import 'package:news_app/core/app_string.dart';
import 'package:news_app/screen/detail/news_card_widget.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});


  @override
  Widget build(BuildContext context) {
    var theme=Theme.of(context).textTheme;
    return Scaffold(
      body: BlocProvider(
        create: (context) => HomeCubit(),
        child: BlocBuilder<HomeCubit,HomeState>(
          builder: (context, state) {
            return  CustomScrollView(
              slivers: [
                SliverAppBar(
                  title: TextFormField(
                    style: theme.bodyMedium,
                    onFieldSubmitted: (value){
                      context.read<HomeCubit>().onSearchSubmit(value);
                    },

                    decoration: InputDecoration(

                      hintText: AppString.search,
                      suffixIcon: Icon(Icons.search),
                      prefixIcon: Icon(Icons.close),
                      border: OutlineInputBorder(

                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child:  NewsCardWidget( ))



              ],
            );
          },

        ),
      ),
    );
  }
}
