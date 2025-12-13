import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/favourite/add_to_favourite_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class AddToFavouriteRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<AddToFavouriteResponse> addToFavourite(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.addTofavourite, data);
      return AddToFavouriteResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}