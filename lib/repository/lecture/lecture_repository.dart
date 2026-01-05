import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/lecture/lecture_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class LectureRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<LeactureModel> fetchLecture(int pageNo, int subjectId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.lectureUrl}$subjectId?page=$pageNo&limit=${ConstantData.limit}');
      return LeactureModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}