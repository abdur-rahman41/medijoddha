import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/reset_password/reset_password_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ResetPasswordRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<ResetPasswordResponse> resetPassword(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.resetPassword, data);
      return ResetPasswordResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}