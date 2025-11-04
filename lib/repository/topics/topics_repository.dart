import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/topics/topics_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class TopicsRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<TopicsModel> fetchTopics(int pageNo,int chapterId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.topics}chapter_id=$chapterId&page=$pageNo&limit=${ConstantData.limit}');
      return TopicsModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}