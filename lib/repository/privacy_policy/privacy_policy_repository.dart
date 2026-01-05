import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/privacy_policy/privacy_policy_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class PrivacyPolicyRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<PrivacyPolicyModel> fetchPrivacyPolicy() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.privacyPolicy);
      return PrivacyPolicyModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}