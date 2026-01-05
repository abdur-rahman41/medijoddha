import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/app_guideline/app_guideline_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class AppGuidelineRepository {

  final _networkServiceApi =  NetworkServiceApi();

  Future<AppGuidelineModel> fetchAppGuideline(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.appGuideline}$pageNo&limit=${ConstantData.limit}');
      return AppGuidelineModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}