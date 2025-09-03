import 'dart:io';

abstract class BaseServiceApi {

  Future<dynamic> getApi(var url);
  Future<dynamic> getWithBodyApi(var url,var data) ;
  Future<dynamic> postApi(var url,var data);
  Future<dynamic> putApi(var url, var data);
  Future<dynamic> deleteApi(var url, var data);
  Future<dynamic>formApi(var url, String method,Map<String,String> fields,Map<String, File?> files);

}