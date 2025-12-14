import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/favourite/toggle_favourite_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ToggleFavouriteRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<ToggleFavouriteResponse> addToFavourite(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.toggleFavourite, data);
      return ToggleFavouriteResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}