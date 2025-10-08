import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/profile/student_profile_edit_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class StudentProfileEditRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<StudentProfileEditResponse> editProfile(StudentProfileEditModel studentProfileEditModel) async{
    try{
      var response = await _networkServiceApi.formApi(ApiEndpoints.studentProfileEdit, 'PUT', studentProfileEditModel.toJson(), studentProfileEditModel.fileJson());
      return StudentProfileEditResponse.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}