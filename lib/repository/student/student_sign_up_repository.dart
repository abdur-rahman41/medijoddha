import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/auth/student/student_sign_up_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class StudentSignUpRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<StudentSignUpResponse> studentSignUp(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.signUp, data);
      return StudentSignUpResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}