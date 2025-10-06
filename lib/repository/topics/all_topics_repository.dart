import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/topics/topics_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class AllTopicsRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<TopicsModel> fetchTopics(int pageNo) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.topics}1&limit=${ConstantData.allLimit}');
      return TopicsModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

  Future<TopicsModel> fetchAllTopics() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.allTopics);
      return TopicsModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

}