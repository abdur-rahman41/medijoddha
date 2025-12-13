import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/favourite/favourite_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class FavouriteRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<FavouriteModel> fetchFavourites(int userId, int page) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.favourite}$userId?page=$page&limit=${ConstantData.limit}');
      return FavouriteModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}