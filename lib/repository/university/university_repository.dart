import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/universitiy/university_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class UniversityRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<UniversityModel> fetchUniversies() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.university);
      return UniversityModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}