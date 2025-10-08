import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/test/test_result_submit_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class TestResultRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<TestResultResponse> submitAnswer(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.testResultSubmit, data);
      return TestResultResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}