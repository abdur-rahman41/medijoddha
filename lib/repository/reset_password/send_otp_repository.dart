import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/reset_password/send_otp_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class SendOtpRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<SendOtpResponse> sendOtp(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.sendOtp,data);
      return SendOtpResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}