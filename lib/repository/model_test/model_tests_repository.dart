import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/model_test/model_tests_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class ModelTestsRepository {

  final _networkServiceApi =  NetworkServiceApi();

  Future<ModelTestsModel> fetchModelTests(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.modelTests}$pageNo&limit=${ConstantData.limit}');
      return ModelTestsModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}