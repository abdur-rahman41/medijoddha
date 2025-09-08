import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/base_service_api.dart';
import 'package:medijoddha/model/error/error_model.dart';
import 'package:mime/mime.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart' as path;

class NetworkServiceApi extends BaseServiceApi{

  @override
  Future<dynamic>getApi(var url) async{
    dynamic jsonResponse;
    String authorization = '';
    try{
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      if(sharedPreferences.containsKey('authorization')){
        authorization = sharedPreferences.getString('authorization').toString();
      }
      var response = await http.get(
        Uri.parse(url),
        headers: <String,String>{
          'Content-Type' : 'application/json; charset=UTF-8',
          'Authorization' : 'Bearer $authorization',
        },
      );
      print(response.body.toString());
      jsonResponse = apiResponse(response);
    }on SocketException{
      throw InternetException('No Internet');
    }on TimeoutException{
      throw RequestTimeOut('Request Time Out');
    }
    return jsonResponse;
  }
  
  @override
  Future<dynamic>getWithBodyApi(var url,var data) async{
    dynamic jsonResponse;
    String authorization = '';
    try{
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      if(sharedPreferences.containsKey('authorization')){
        authorization = sharedPreferences.getString('authorization').toString();
      }
      var client = http.Client();
      var request = http.Request('GET', Uri.parse(url))
        ..headers.addAll({
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $authorization',
        })
        ..body = jsonEncode(data);

      var streamedResponse = await client.send(request);
      var response = await http.Response.fromStream(streamedResponse);
      jsonResponse = apiResponse(response);
    }on SocketException{
      throw InternetException('No Internet');
    }on TimeoutException{
      throw RequestTimeOut('Request Time Out');
    }
    return jsonResponse;
  }

  @override
  Future<dynamic>postApi(var url, var data) async{
    dynamic jsonResponse;
    String authorization = '';
    try{
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      if(sharedPreferences.containsKey('authorization')){
        authorization = sharedPreferences.getString('authorization').toString();
      }
      var response = await http.post(
        Uri.parse(url),
        headers: <String,String>{
          'Content-Type' : 'application/json; charset=UTF-8',
          'Authorization' : 'Bearer $authorization',
        },
        body: jsonEncode(data),
      );
      jsonResponse = apiResponse(response);
    }on SocketException{
      throw InternetException('No Internet');
    }on TimeoutException{
      throw RequestTimeOut('Request Time Out');
    }
    return jsonResponse;
  }

  @override
  Future<dynamic> putApi(url, data) async{
    dynamic jsonResponse;
    String authorization = '';
    try{
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      if(sharedPreferences.containsKey('authorization')){
        authorization = sharedPreferences.getString('authorization').toString();
      }
      var response = await http.put(
        Uri.parse(url),
        headers: <String,String>{
          'Content-Type' : 'application/json; charset=UTF-8',
          'Authorization' : 'Bearer $authorization',
        },
        body: jsonEncode(data),
      );
      jsonResponse = apiResponse(response);
    }on SocketException{
      throw InternetException('No Internet');
    }on TimeoutException{
      throw RequestTimeOut('Request Time Out');
    }
    return jsonResponse;
  }

  @override
  Future<dynamic> deleteApi(url, data) async{
    dynamic jsonResponse;
    String authorization = '';
    try{
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      if(sharedPreferences.containsKey('authorization')){
        authorization = sharedPreferences.getString('authorization').toString();
      }
      var response = await http.delete(
        Uri.parse(url),
        headers: <String,String>{
          'Content-Type' : 'application/json; charset=UTF-8',
          'Authorization' : 'Bearer $authorization',
        },
        body: jsonEncode(data),
      );
      jsonResponse = apiResponse(response);
    }on SocketException{
      throw InternetException('No Internet');
    }on TimeoutException{
      throw RequestTimeOut('Request Time Out');
    }
    return jsonResponse;
  }

  @override
  Future<dynamic>formApi(var url, String method,Map<String,String> fields,Map<String, File?> files) async{
    dynamic jsonResponse;
    String authorization = '';
    try{
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      if(sharedPreferences.containsKey('authorization')){
        authorization = sharedPreferences.getString('authorization').toString();
      }
      var request = http.MultipartRequest(method,Uri.parse(url));
      request.headers.addAll({
        'Content-Type' : 'application/json; charset=UTF-8',
        'Authorization' : 'Bearer $authorization',
      });

      if(fields.isNotEmpty){
        request.fields.addAll(fields);
      }

      if(files.isNotEmpty){
        for(var entry in files.entries){
          if(entry.value != null){
            String rawFilename = path.basename(entry.value!.path);
            String fileName = rawFilename.replaceAll(' ', '_');
            String mimeType = lookupMimeType(entry.value!.path) ?? 'application/octet-stream';
            request.files.add(
              await http.MultipartFile.fromPath(
                entry.key, 
                entry.value!.path,
                filename: fileName,
                contentType: MediaType.parse(mimeType),
              ),
            );
          }
        }
      }
      
      var res = await request.send();
      var response = await res.stream.bytesToString();
      jsonResponse = jsonDecode(response);
      if(res.statusCode == 200 || res.statusCode == 201){
        return jsonResponse;
      }else{
        throw Failure(jsonResponse['message'] ?? res.reasonPhrase.toString() ?? 'Unknown Error');
      }
    }on SocketException{
      throw InternetException('No Internet');
    }on TimeoutException{
      throw RequestTimeOut('Request Time Out');
    }
  }

  dynamic apiResponse(http.Response response){
    var res = ErrorModel.fromJson(jsonDecode(response.body.toString()));
    switch(response.statusCode){
      case 200 :
        return jsonDecode(response.body.toString());
      case 201 :
        return jsonDecode(response.body.toString());
      default:
        throw Failure(res.errors!.first.msg.toString());
    }
  }

}