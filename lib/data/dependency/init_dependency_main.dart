part of 'init_dependency.dart';

class InitDependencyMain {

  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (context) => StudentSignInViewModel()),
    ChangeNotifierProvider(create: (context) => StudentSignUpViewModel()),
    ChangeNotifierProvider(create: (context) => ProgramViewModel()),
    ChangeNotifierProvider(create: (context) => CourseViewModel()),
    ChangeNotifierProvider(create: (context) => SubjectViewModel()),
    ChangeNotifierProvider(create: (context) => ChapterViewModel()),
    ChangeNotifierProvider(create: (context) => TopicsViewModel()),
    ChangeNotifierProvider(create: (context) => SendOtpViewModel()),
    ChangeNotifierProvider(create: (context) => VerifyOtpViewModel()),
    ChangeNotifierProvider(create: (context) => ResetPasswordViewModel()),
    ChangeNotifierProvider(create: (context) => BoardViewModel()),
    ChangeNotifierProvider(create: (context) => SchoolCollegeViewModel()),
    ChangeNotifierProvider(create: (context) => UniversityViewModel()),
    ChangeNotifierProvider(create: (context) => BoardQuestionViewModel()),
    ChangeNotifierProvider(create: (context) => SchoolCollegeQuestionViewModel()),
    ChangeNotifierProvider(create: (context) => UniversityQuestionViewModel()),
    ChangeNotifierProvider(create: (context) => SubjectChapterTopicQuestionViewModel()),
    ChangeNotifierProvider(create: (context) => ModelTestViewModel()),
    ChangeNotifierProvider(create: (context) => ModelTestQuestionViewModel()),
    ChangeNotifierProvider(create: (context) => AddDoubtClearQuestionViewModel()),
    ChangeNotifierProvider(create: (context) => DoubtQuestionViewModel()),
    ChangeNotifierProvider(create: (context) => IdViewModel()),
    ChangeNotifierProvider(create: (context) => ExamMakerViewModel()),
    ChangeNotifierProvider(create: (context) => DoubtQuestionAnswerViewModel()),
    ChangeNotifierProvider(create: (context) => MedicalAdmissionProcessViewModel()),
    ChangeNotifierProvider(create: (context) => MedicalNoticeViewModel()),
    ChangeNotifierProvider(create: (context) => MedicalCollegeViewModel()),
    ChangeNotifierProvider(create: (context) => BannerViewModel()),
    ChangeNotifierProvider(create: (context) => AllSubjectViewModel()),
    ChangeNotifierProvider(create: (context) => FlashCardQuestionViewModel()),
    ChangeNotifierProvider(create: (context) => AllChapterViewModel()),
    ChangeNotifierProvider(create: (context) => AllTopicsViewModel()),
    ChangeNotifierProvider(create: (context) => MnemonicsViewModel()),
    ChangeNotifierProvider(create: (context) => ChapterQuestionViewModel()),

  ];
}