class SubjectModel {
  String? courseId;
  List<Subjects>? subjects;

  SubjectModel({this.courseId, this.subjects});

  SubjectModel.fromJson(Map<String, dynamic> json) {
    courseId = json['course_id'];
    if (json['subjects'] != null) {
      subjects = <Subjects>[];
      json['subjects'].forEach((v) {
        subjects!.add(Subjects.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['course_id'] = courseId;
    if (subjects != null) {
      data['subjects'] = subjects!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subjects {
  int? id;
  int? subjectId;
  String? subjectName;
  String? subjectTitle;
  String? subjectShortDes;
  int? subjectIsDraft;
  int? subjectIsPublished;
  String? subjectImage;

  Subjects(
      {this.id,
      this.subjectId,
      this.subjectName,
      this.subjectTitle,
      this.subjectShortDes,
      this.subjectIsDraft,
      this.subjectIsPublished,
      this.subjectImage});

  Subjects.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subjectId = json['subject_id'];
    subjectName = json['subject_name'];
    subjectTitle = json['subject_title'];
    subjectShortDes = json['subject_short_des'];
    subjectIsDraft = json['subject_is_draft'];
    subjectIsPublished = json['subject_is_published'];
    subjectImage = json['subject_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['subject_id'] = subjectId;
    data['subject_name'] = subjectName;
    data['subject_title'] = subjectTitle;
    data['subject_short_des'] = subjectShortDes;
    data['subject_is_draft'] = subjectIsDraft;
    data['subject_is_published'] = subjectIsPublished;
    data['subject_image'] = subjectImage;
    return data;
  }
}
