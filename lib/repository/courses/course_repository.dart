import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/courses/course_model.dart';
import 'package:medijoddha/resources/data/constant_data.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class CourseRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<CourseModel> fetchCourses(int pageNo,int programId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.course}$pageNo&limit=${ConstantData.limit}&program_id=$programId');
      return CourseModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

  Future<CourseModel> fetchAllCourses() async{
    try{
      var response = await _networkServiceApi.getApi(ApiEndpoints.allCourse);
      return CourseModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

  Future<CourseModel> fetchAllCourseByProgramId(int programId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.courseByProgramId}$programId');
      return CourseModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }

}