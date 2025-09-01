import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/controller/network/requset_const.dart';
import 'package:news_app/model/news_details_model.dart';
import 'package:news_app/model/tab_model.dart';

abstract class NewsRequest {
  static Future<List<SourceListData> >getNewsSources(String cateoryId) async {
    Map<String, dynamic> queryPar = {
      'apiKey': RequstConst.apiKey,
      'category': cateoryId
    };
    http.Response response = await http.get(
        Uri.https(RequstConst.baseUrl, RequstConst.sourcesEndPoint, queryPar));
    if(response.statusCode==200){
      var date=jsonDecode(response.body);
      return SourceData.fromJson(date).sourcesList;
    }
    else{throw Exception('Error to get data');
   }
  }
  static Future<List <Articals>>getNewsDetails({required String newsChannel,required String cateoryId})async{
    Map<String ,dynamic> query={'apiKey':RequstConst.apiKey,
      'sources':newsChannel,
    };
    http.Response response=await http.get( Uri.https(RequstConst.baseUrl,RequstConst.headlineEndPoint,query));
    if(response.statusCode==200){
      var data=jsonDecode(response.body);
      return news_details_model.formJson(data).articles;
    }
    else{throw Exception('Error to get data');}
  }
  static Future<List <Articals>>getSearchArticals({required String searchTiltle})async{
    Map<String ,dynamic> query={
      'apiKey':RequstConst.apiKey,
      'q':searchTiltle,
      'pageSize':'10',
      'page':'1'
    };
    http.Response response=await http.get( Uri.https(RequstConst.baseUrl,RequstConst.everyThingEndPoint,query));
    if(response.statusCode==200){
      var data=jsonDecode(response.body);
      return news_details_model.formJson(data).articles;
    }
    else{throw Exception('Error to get data');}
  }
}
