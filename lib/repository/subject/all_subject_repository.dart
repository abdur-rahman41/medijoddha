import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/subject/all_subject_model.dart';
import 'package:medijoddha/model/subject/subject_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class AllSubjectRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<SubjectModel> fetchAllSubjects(int courseId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.allSubject}$courseId');
      return SubjectModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

  Future<AllSubjectModel> fetchAllSubjectsWithoutCourseId() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.allSubjectWithoutCourseId);
      return AllSubjectModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

}