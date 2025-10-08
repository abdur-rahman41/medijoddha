import 'dart:io';

class StudentProfileEditModel {

  final String fullName;
  final String mobileNumber;
  final String institutetype;
  final String institutionName;
  final String className;
  final String year;
  final String admissiontype;
  final String email;
  final File? avatar;

  StudentProfileEditModel({
    required this.fullName,
    required this.mobileNumber,
    required this.institutetype,
    required this.institutionName,
    required this.className,
    required this.year,
    required this.admissiontype,
    required this.email,
    required this.avatar,
  });

  Map<String,String> toJson(){
    return <String,String>{
      'full_name' : fullName,
      'mobile_number' : mobileNumber,
      'institution_type' : institutetype,
      'institution_name' : institutionName,
      'class' : className,
      'year' : year,
      'admission_type' : admissiontype,
      'email' : email,
    };
  }

  Map<String,File?> fileJson(){
    return <String,File?>{
      'image' : avatar,
    };
  }

}

class StudentProfileEditResponse{

  final bool? success;
  final String? message;
  
  StudentProfileEditResponse({
    this.success,
    this.message,
  });

  factory StudentProfileEditResponse.fromJson(Map<String,dynamic> json){
    return StudentProfileEditResponse(
      success: json['success'],
      message: json['message'],
    );
  }

}