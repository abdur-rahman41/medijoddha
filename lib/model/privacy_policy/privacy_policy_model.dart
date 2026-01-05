class PrivacyPolicyModel {
  Policy? policy;

  PrivacyPolicyModel({this.policy});

  PrivacyPolicyModel.fromJson(Map<String, dynamic> json) {
    policy =
        json['policy'] != null ? Policy.fromJson(json['policy']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (policy != null) {
      data['policy'] = policy!.toJson();
    }
    return data;
  }
}

class Policy {
  int? id;
  String? aboutUs;
  String? termsCondition;
  String? privacyPolicy;
  String? createdAt;
  String? updatedAt;

  Policy(
      {this.id,
      this.aboutUs,
      this.termsCondition,
      this.privacyPolicy,
      this.createdAt,
      this.updatedAt});

  Policy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    aboutUs = json['about_us'];
    termsCondition = json['terms_condition'];
    privacyPolicy = json['privacy_policy'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['about_us'] = aboutUs;
    data['terms_condition'] = termsCondition;
    data['privacy_policy'] = privacyPolicy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
