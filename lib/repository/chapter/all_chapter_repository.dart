import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/chapter/chapter_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class AllChapterRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<ChapterModel> fetchAllChapters(int subjectId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.chapters}1&limit=${ConstantData.allLimit}&subject_id=$subjectId');
      return ChapterModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

  Future<ChapterModel> fetchAllChaptersWithoutSubjectId() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.allChapters);
      return ChapterModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

}