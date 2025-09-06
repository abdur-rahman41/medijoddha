import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/reset_password/verify_otp_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class VerifyOtpRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<VerifyOtpResponse> verifyOtp(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.verifyOtp, data);
      return VerifyOtpResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}