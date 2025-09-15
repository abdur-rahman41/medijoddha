import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/live_exam/live_exam_result_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class LiveExamResultRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<LiveExamResultModel> fetchResult(int userId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.liveExamResult}$userId');
      return LiveExamResultModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}