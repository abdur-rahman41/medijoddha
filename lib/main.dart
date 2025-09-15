import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medijoddha/core/routes/routes.dart';
import 'package:medijoddha/view_models/auth/student/student_sign_in_view_model.dart';
import 'package:medijoddha/view_models/auth/student/student_sign_up_view_model.dart';
import 'package:medijoddha/view_models/board/board_view_model.dart';
import 'package:medijoddha/view_models/chapter/chapter_view_model.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/courses/course_view_model.dart';
import 'package:medijoddha/view_models/board_question/board_question_view_model.dart';
import 'package:medijoddha/view_models/doubt_clear_question/add_doubt_clear_question_view_model.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_question_answer_view_model.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_question_view_model.dart';
import 'package:medijoddha/view_models/exam_maker/exam_maker_view_model.dart';
import 'package:medijoddha/view_models/medical_admission/medical_admission_process_view_model.dart';
import 'package:medijoddha/view_models/medical_admission/medical_college_view_model.dart';
import 'package:medijoddha/view_models/medical_admission/medical_notice_view_model.dart';
import 'package:medijoddha/view_models/model_test/model_test_question_view_model.dart';
import 'package:medijoddha/view_models/model_test/model_test_view_model.dart';
import 'package:medijoddha/view_models/program/program_view_model.dart';
import 'package:medijoddha/view_models/reset_password/reset_password_view_model.dart';
import 'package:medijoddha/view_models/reset_password/send_otp_view_model.dart';
import 'package:medijoddha/view_models/reset_password/verify_otp_view_model.dart';
import 'package:medijoddha/view_models/school_college/school_college_view_model.dart';
import 'package:medijoddha/view_models/school_college_question/school_college_question_view_model.dart';
import 'package:medijoddha/view_models/subject/subject_view_model.dart';
import 'package:medijoddha/view_models/subject_chapter_topic_question/subject_chapter_topic_question_view_model.dart';
import 'package:medijoddha/view_models/topics/topics_view_model.dart';
import 'package:medijoddha/view_models/university/university_view_model.dart';
import 'package:medijoddha/view_models/university_question/university_question_view_model.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  //await InitDependencyMain.injectDependency();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp,DeviceOrientation.portraitDown]);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.light.copyWith(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
    )
  );
  runApp(const Medijoddha());
}

class Medijoddha extends StatelessWidget {
  const Medijoddha({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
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
      ],
      child: MaterialApp.router(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        ),
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

