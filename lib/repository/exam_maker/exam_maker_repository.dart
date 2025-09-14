import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/exam_maker/exam_maker_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ExamMakerRepository {

  final _networkServiceApi =  NetworkServiceApi();

  Future<ExamMakerResponse> makeExam(var data) async{
    try{
      var response = await _networkServiceApi.postApi(ApiEndpoints.examMaker, data);
      return ExamMakerResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}