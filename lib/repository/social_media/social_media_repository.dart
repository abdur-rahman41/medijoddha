import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/social_media/social_media_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class SocialMediaRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<SocialMediaModel> fetchSocialMedia() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.socialMedia);
      return SocialMediaModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}