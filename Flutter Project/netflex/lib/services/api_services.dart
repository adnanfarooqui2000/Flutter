import 'dart:convert';
import 'dart:developer';
import 'package:netflex/common/utils.dart';
import 'package:netflex/models/upcomming_models.dart';
import 'package:http/http.dart' as http ;

const baseUrl='https://api.themoviedb.org/3/';
var key ="?api_Key=$apiKey";
late String endPoint;

class ApiServices {
  Future<UpCommingmovieModels> getupCommingmoviemodels()async{
    endPoint='movie/upcomm';
    final url ='$baseUrl$endPoint$key';
    final response = await http.get(Uri.parse(url));
    if(response.statusCode==200){
      log("Success Full}");
      return UpCommingmovieModels.fromJson(jsonDecode(response.body));
    }
    throw Exception("__Opps__Error Occurs\n Failed To Load Up Comming Movies");
  }
}