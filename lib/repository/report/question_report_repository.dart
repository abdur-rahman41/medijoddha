import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/report/question_report_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class QuestionReportRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<QuestionReportResponse> report(QuestionReportModel questionReportModel) async{
    try{
      var response = await _networkServiceApi.formApi(ApiEndpoints.questionReport, 'POST', questionReportModel.toJson(), questionReportModel.fileJson());
      return QuestionReportResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}