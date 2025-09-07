import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/school_college/school_college_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class SchoolCollegeRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<SchoolCollegeModel> fetchSchoolCollege() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.schoolCollegeUrl);
      return SchoolCollegeModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}