import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/cubit_controller/state_controller.dart';
import 'package:news_app/controller/network/news_request.dart';
import 'package:news_app/core/app_asset.dart';
import 'package:news_app/core/app_route.dart';
import 'package:news_app/core/app_string.dart';
import 'package:news_app/model/category_model.dart';
import 'package:news_app/model/news_details_model.dart';
import 'package:news_app/model/tab_model.dart';

class HomeCubit extends Cubit<HomeState>{
  HomeCubit() : super(InitialHomeState() ) ;
  String? _categorySelected;
  String? get categorySelected => _categorySelected;
  int _currentIndex=0;
  int  get currentIndex=>_currentIndex;
  String? _ExpError;
  String?  get ExpError=>_ExpError;
  List<SourceListData> _sources=[];
  List<SourceListData> get sources=>_sources;
  List<Articals> _articalsList=[];
  List<Articals> get articalsList=>_articalsList;
   List<CategoryModel> categoryList = [
    CategoryModel(
        categoryName: AppString.general,
        catImg: AppAssets.generalImg,
        categoryId: 'general'),
    CategoryModel(
        categoryName: AppString.business,
        catImg: AppAssets.businessImg,
        categoryId: 'business'),
    CategoryModel(
        categoryName: AppString.sport,
        catImg: AppAssets.sportImg,
        categoryId: 'sports'),
    CategoryModel(
        categoryName: AppString.health,
        catImg: AppAssets.healthImg,
        categoryId: 'health'),
    CategoryModel(
        categoryName: AppString.entertinment,
        catImg: AppAssets.entertinmentImg,
        categoryId: 'entertainment'),
    CategoryModel(
        categoryName: AppString.technology,
        catImg: AppAssets.technologyImg,
        categoryId: 'technology'),
    CategoryModel(
        categoryName: AppString.science,
        catImg: AppAssets.scieneceImg,
        categoryId: 'science'),
  ];
   getCatID( CategoryModel category1) {
    _categorySelected=category1.categoryId;
    emit(GetCategoryId());
    getSourcesList(_categorySelected!);

  }
  Future<void> getSourcesList(String categoryId)async{
    try{
    _sources =await NewsRequest.getNewsSources(categoryId);
    if(_sources.isEmpty){
      emit(LoadingDate());
    }
    else {
      emit(GetSourceList());
    }
  }
  catch(e){
      _ExpError=e.toString();
      emit(ErrorExption());
  }}
  changeIndexOfTab(int index)async{
     _currentIndex=index;
     getArticalsList(_sources[_currentIndex].name, _categorySelected!);
  }
  getArticalsList(String newsId,String categoryId)async{
     try {
       log(newsId,name: categoryId);
      _articalsList= await NewsRequest.getNewsDetails(newsChannel: newsId, cateoryId: categoryId);
      if(_articalsList.isEmpty){
        emit(LoadingDate());
      }
      else {
        emit(GetArticalsList());
      }
     }catch(ex){
       _ExpError=ex.toString();
       emit(ErrorExption());
     }
  }
  onSearchSubmit(String value)async {
    try{
      _articalsList=await NewsRequest.getSearchArticals(searchTiltle: value);
      emit(SearchSubmitedState());
    }catch(ex){
      _ExpError=ex.toString();
      emit(ErrorExption());
    }

  }


}

