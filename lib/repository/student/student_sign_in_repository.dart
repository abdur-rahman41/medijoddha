import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/auth/student/student_sign_in_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class StudentSignInRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<StudentSignInResponse> signIn(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.signIn, data);
      return StudentSignInResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}