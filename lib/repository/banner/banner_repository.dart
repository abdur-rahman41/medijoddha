import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/banner/banner_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class BannerRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<BannerModel> fetchBanners() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.banner);
      return BannerModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}