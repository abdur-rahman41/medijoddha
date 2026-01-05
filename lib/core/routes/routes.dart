import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/global_navigator.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/views/about_us/about_us.dart';
import 'package:medijoddha/views/contact_us/pages/contact_us.dart';
import 'package:medijoddha/views/exam/widgets/mode/practice/practice_exam_successful.dart';
import 'package:medijoddha/views/Live_exam/pages/live_exam.dart';
import 'package:medijoddha/views/Live_exam/pages/live_exam_result.dart';
import 'package:medijoddha/views/auth/pages/registration_success.dart';
import 'package:medijoddha/views/auth/pages/sign_in.dart';
import 'package:medijoddha/views/auth/pages/sign_in_role.dart';
import 'package:medijoddha/views/auth/pages/sign_up.dart';
import 'package:medijoddha/views/board/pages/boards.dart';
import 'package:medijoddha/views/board_question/pages/chapter_wise_board_exam.dart';
import 'package:medijoddha/views/central_question_archieve/pages/central_question_archieve.dart';
import 'package:medijoddha/views/central_result/pages/central_result.dart';
import 'package:medijoddha/views/chapter/pages/chapter_exam.dart';
import 'package:medijoddha/views/doubt_clear_question/pages/doubt_clear_details.dart';
import 'package:medijoddha/views/exam_maker/pages/exam_maker.dart';
import 'package:medijoddha/views/favourite/pages/favourite.dart';
import 'package:medijoddha/views/flash_card/pages/flash_card.dart';
import 'package:medijoddha/views/flash_card/pages/flash_card_result.dart';
import 'package:medijoddha/views/flash_card/pages/flash_card_successful.dart';
import 'package:medijoddha/views/image/image_view.dart';
import 'package:medijoddha/views/lecture/pages/lecture.dart';
import 'package:medijoddha/views/medical_admission/pages/admission/medical_admission_notice_details.dart';
import 'package:medijoddha/views/medical_admission/pages/colleges/medical_image_view.dart';
import 'package:medijoddha/views/medical_admission/pages/eligiblity/eligiblity_check.dart';
import 'package:medijoddha/views/medical_admission/pages/admission/medical_admission_information.dart';
import 'package:medijoddha/views/medical_admission/pages/admission/medical_admission_notice.dart';
import 'package:medijoddha/views/medical_admission/pages/admission/medical_admission_process.dart';
import 'package:medijoddha/views/medical_admission/pages/colleges/medical_college_details.dart';
import 'package:medijoddha/views/medical_admission/pages/colleges/medical_colleges.dart';
import 'package:medijoddha/views/medical_admission/pages/eligiblity/eligiblity_result.dart';
import 'package:medijoddha/views/mnemonics/pages/mnemonics.dart';
import 'package:medijoddha/views/mnemonics/pages/mnemonics_result.dart';
import 'package:medijoddha/views/model_test/pages/model_test.dart';
import 'package:medijoddha/views/model_test/pages/model_test_exam.dart';
import 'package:medijoddha/views/more/pages/more.dart';
import 'package:medijoddha/views/practice_exam/pages/practice_exam.dart';
import 'package:medijoddha/views/privacy_policy/privacy_policy.dart';
import 'package:medijoddha/views/profile/pages/student/edit_profile.dart';
import 'package:medijoddha/views/profile/pages/student/my_profile.dart';
import 'package:medijoddha/views/profile/pages/teacher/teacher_edit_profile.dart';
import 'package:medijoddha/views/programs/pages/all_programs.dart';
import 'package:medijoddha/views/buy_premium_program/pages/buy_premium_program.dart';
import 'package:medijoddha/views/buy_premium_program/pages/buy_premium_program_two.dart';
import 'package:medijoddha/views/chapter/pages/chapter.dart';
import 'package:medijoddha/views/menu/pages/menu.dart';
import 'package:medijoddha/views/course/pages/courses.dart';
import 'package:medijoddha/views/board_question/pages/exam_mode.dart';
import 'package:medijoddha/views/board_question/pages/board_exam_page.dart';
import 'package:medijoddha/views/board_question/pages/exam_set.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_successful.dart';
import 'package:medijoddha/views/buy_premium_program/pages/premium_program_buy_successful.dart';
import 'package:medijoddha/views/doubt_clear_question/pages/ask_question.dart';
import 'package:medijoddha/views/doubt_clear_question/pages/doubt_clear.dart';
import 'package:medijoddha/views/question_and_answer/pages/question_details.dart';
import 'package:medijoddha/views/question_and_answer/pages/topic_wise_question.dart';
import 'package:medijoddha/views/reference_book/pages/reference_book.dart';
import 'package:medijoddha/views/reference_book/pages/reference_book_exam.dart';
import 'package:medijoddha/views/reset_password/pages/reset_password.dart';
import 'package:medijoddha/views/reset_password/pages/send_otp.dart';
import 'package:medijoddha/views/reset_password/pages/verify_otp.dart';
import 'package:medijoddha/views/rootpage/pages/rootpage.dart';
import 'package:medijoddha/views/school_college/pages/school_and_college.dart';
import 'package:medijoddha/views/school_college_question/pages/school_college_exam.dart';
import 'package:medijoddha/views/search_topic/pages/search_any_topic.dart';
import 'package:medijoddha/views/search_topic/pages/search_topic_result.dart';
import 'package:medijoddha/views/social_media/pages/social_media.dart';
import 'package:medijoddha/views/splash_screen/pages/splash_screen.dart';
import 'package:medijoddha/views/subject/pages/subjects.dart';
import 'package:medijoddha/views/subject_chapter_topic_question/pages/subject_chapter_topic_exam.dart';
import 'package:medijoddha/views/suggetion_group/pages/suggetion_group.dart';
import 'package:medijoddha/views/terms_and_condition/terms_and_condition.dart';
import 'package:medijoddha/views/test/pages/practice_exam_solve_sheet.dart';
import 'package:medijoddha/views/test/pages/test_solve_sheet.dart';
import 'package:medijoddha/views/topic/pages/topics.dart';
import 'package:medijoddha/views/university/pages/university.dart';
import 'package:medijoddha/views/university_questions/pages/university_exam.dart';
import 'package:medijoddha/views/video/pages/app_guideline.dart';
import 'package:medijoddha/views/video/pages/medijoddha_video_player.dart';

final router = GoRouter(
  navigatorKey: globalNavigatorKey,
  routes: [
    GoRoute(
      path: '/',
      name: RouteConstants.splashScreen,
      builder: (context, state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: '/signInRole',
      name: RouteConstants.signInRole,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SignInRole(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/signIn',
      name: RouteConstants.signIn,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SignIn(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/signUp',
      name: RouteConstants.signUp,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SignUp(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/registrationSuccess',
      name: RouteConstants.registrationSuccess,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const RegistrationSuccess(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/rootpage',
      name: RouteConstants.rootpage,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Rootpage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/allProgram',
      name: RouteConstants.allProgram,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const AllPrograms(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/courses',
      name: RouteConstants.courses,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Courses(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/menu',
      name: RouteConstants.menu,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Menu(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/chapter',
      name: RouteConstants.chapter,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Chapter(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/examSet',
      name: RouteConstants.examSet,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ExamSet(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/examMode',
      name: RouteConstants.examMode,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ExamMode(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/boardExamPage',
      name: RouteConstants.boardExamPage,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const BoardExamPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/schoolCollegeExam',
      name: RouteConstants.schoolCollegeExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SchoolCollegeExam(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/universityExam',
      name: RouteConstants.universityExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const UniversityExam(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/subjectChapterTopicExam',
      name: RouteConstants.subjectChapterTopicExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SubjectChapterTopicExam(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/examSuccessful',
      name: RouteConstants.examSuccessful,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ExamSuccessful(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/practiceExamSuccess',
      name: RouteConstants.practiceExamSuccess,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const PracticeExamSuccessful(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/buyPremiumProgramTwo',
      name: RouteConstants.buyPremiumProgramTwo,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const BuyPremiumProgramTwo(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/buyPremiumProgram',
      name: RouteConstants.buyPremiumProgram,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const BuyPremiumProgram(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/premiumProgramBuySuccessful',
      name: RouteConstants.premiumProgramBuySuccessful,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const  PremiumProgramBuySuccessful(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/askQuestion',
      name: RouteConstants.askQuestion,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const AskQuestion(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/doubtClear',
      name: RouteConstants.doubtClear,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const DoubtClear(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/doubtClearDetails',
      name: RouteConstants.doubtClearDetails,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const DoubtClearDetails(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/topicWiseQuestion',
      name: RouteConstants.topicWiseQuestion,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const TopicWiseQuestion(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/questionDetails',
      name: RouteConstants.questionDetails,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const QuestionDetails(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/examMaker',
      name: RouteConstants.examMaker,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ExamMaker(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/suggetionGroup',
      name: RouteConstants.suggetionGroup,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SuggetionGroup(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/centralResult',
      name: RouteConstants.centralResult,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const CentralResult(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/centralQuestionArchieve',
      name: RouteConstants.centralQuestionArchieve,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const CentralQuestionArchieve(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/searchAnyTopic',
      name: RouteConstants.searchAnyTopic,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SearchAnyTopic(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/searchTopicResult',
      name: RouteConstants.searchTopicResult,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SearchTopicResult(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/myProfile',
      name: RouteConstants.myProfile,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MyProfile(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/editProfile',
      name: RouteConstants.editProfile,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const  EditProfile(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/more',
      name: RouteConstants.more,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const  More(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/medicalAdmissionInformation',
      name: RouteConstants.medicalAdmissionInformation,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MedicalAdmissionInformation(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/medicalAdmissionProcess',
      name: RouteConstants.medicalAdmissionProcess,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MedicalAdmissionProcess(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/medicalAdmissionNotice',
      name: RouteConstants.medicalAdmissionNotice,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MedicalAdmissionNotice(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/medicalAdmissionNoticeDetails',
      name: RouteConstants.medicalAdmissionNoticeDetails,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MedicalAdmissionNoticeDetails(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/medicalColleges',
      name: RouteConstants.medicalColleges,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MedicalColleges(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/medicalCollegeDetails',
      name: RouteConstants.medicalCollegeDetails,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MedicalCollegeDetails(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/eligiblityCheck',
      name: RouteConstants.eligiblityCheck,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const EligiblityCheck(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/eligiblityResult',
      name: RouteConstants.eligiblityResult,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const EligiblityResult(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/appGuideline',
      name: RouteConstants.appGuideline,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const AppGuideline(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/flashCard',
      name: RouteConstants.flashCard,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const FlashCard(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/flashCardResult',
      name: RouteConstants.flashCardResult,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const FlashCardResult(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/flashCardSuccessful',
      name: RouteConstants.flashCardSuccessful,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const FlashCardSuccessful(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/mnemonics',
      name: RouteConstants.mnemonics,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Mnemonics(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/mnemonicsResult',
      name: RouteConstants.mnemonicsResult,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MnemonicsResult(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/techerProfile',
      name: RouteConstants.teacherProfile,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const  TeacherEditProfile(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/techerEditProfile',
      name: RouteConstants.teacherEditProfile,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const TeacherEditProfile(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/subjects',
      name: RouteConstants.subjects,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Subjects(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/topics',
      name: RouteConstants.topics,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Topics(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/sendOtp',
      name: RouteConstants.sendOtp,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SendOtp(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/verifyOtp',
      name: RouteConstants.verifyOtp,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const VerifyOtp(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/resetPassword',
      name: RouteConstants.resetPassword,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ResetPassword(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/boards',
      name: RouteConstants.boards,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Boards(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/schoolAndCollege',
      name: RouteConstants.schoolAndCollege,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SchoolAndCollege(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/university',
      name: RouteConstants.university,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const University(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/modelTest',
      name: RouteConstants.modelTest,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ModelTest(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/modelTestExam',
      name: RouteConstants.modelTestExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ModelTestExam(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/liveExamResult',
      name: RouteConstants.liveExamResult,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const LiveExamResult(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/liveExam',
      name: RouteConstants.liveExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const LiveExam(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/chapterExam',
      name: RouteConstants.chapterExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ChapterExam(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/referenceBook',
      name: RouteConstants.referenceBook,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ReferenceBook(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/referenceBookExam',
      name: RouteConstants.referenceBookExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ReferenceBookExam(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/chapterWiseBoardExam',
      name: RouteConstants.chapterWiseBoardExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ChapterWiseBoardExam(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/medicalImageView',
      name: RouteConstants.medicalImageView,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const MedicalImageView(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/testSolveSheet',
      name: RouteConstants.testSolveSheet,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const TestSolveSheet(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/practiceExamSolveSheet',
      name: RouteConstants.practiceExamSolveSheet,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const PracticeExamSolveSheet(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/practiceExam',
      name: RouteConstants.practiceExam,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const PracticeExam(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/favourite',
      name: RouteConstants.favourite,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Favourite(), 
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/privacyPolicy',
      name: RouteConstants.privacyPolicy,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const PrivacyPolicy(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/termsAndCondition',
      name: RouteConstants.termsAndCondition,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const TermsAndCondition(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/aboutUs',
      name: RouteConstants.aboutUs,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const AboutUs(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/socialMedia',
      name: RouteConstants.socialMedia,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SocialMedia(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var tween = Tween(begin: const Offset(1.0, 0.0),end: Offset.zero).chain(CurveTween(curve: Curves.easeIn));
          return SlideTransition(
            key: state.pageKey,
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/videoPlayer/:videoUrl',
      name: RouteConstants.videoPlayer,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: MedijoddhaVideoPlayer(videoUrl: state.pathParameters['videoUrl']!,),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/contactUs',
      name: RouteConstants.contactUs,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const ContactUs(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/lecture',
      name: RouteConstants.lecture,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const Lecture(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: '/imageView/:imageUrl',
      name: RouteConstants.imageView,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: ImageView(imageUrl: state.pathParameters['imageUrl']!),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            key: state.pageKey,
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
  ]
);