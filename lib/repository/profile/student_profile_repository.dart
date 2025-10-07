import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/profile/student_profile_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class StudentProfileRepository {

  final _networkServiceApi =  NetworkServiceApi();

  Future<StudentProfileModel> fetchStudentProfile() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.studentProfile);
      return StudentProfileModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}