import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/network/news_request.dart';
import 'package:news_app/controller/search_controller/search_state.dart';
import 'package:news_app/model/news_details_model.dart';

class SearchCubit extends Cubit<SearchState>{
  SearchCubit():super(InitialSearchState());
  List<Articals> _articalsList=[];
  List<Articals> get articalsList=>_articalsList;
  String? _ExpError;
  String?  get ExpError=>_ExpError;

}