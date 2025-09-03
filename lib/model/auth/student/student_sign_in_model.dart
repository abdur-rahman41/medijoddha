class StudentSignInModel {

  final String mobileNumber;
  final String password;

  StudentSignInModel({
    required this.mobileNumber,
    required this.password,
  });

  Map<String,dynamic> toJson(){
    return <String,dynamic>{
      'mobile_number' : mobileNumber,
      'password' : password,
    };
  }

}

class StudentSignInResponse {
  String? message;
  String? token;
  User? user;

  StudentSignInResponse({this.message, this.token, this.user});

  StudentSignInResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    token = json['token'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['token'] = token;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? fullName;
  dynamic email;
  String? mobileNumber;

  User({this.id, this.fullName, this.email, this.mobileNumber});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    email = json['email'];
    mobileNumber = json['mobile_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['full_name'] = fullName;
    data['email'] = email;
    data['mobile_number'] = mobileNumber;
    return data;
  }
}
