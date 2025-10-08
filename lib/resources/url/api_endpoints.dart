class ApiEndpoints {

  static String baseUrl = 'https://medijoddha.save71.net/api';
  static String signUp = '$baseUrl/auth/signup';
  static String signIn = '$baseUrl/auth/login';
  static String allProgram = '$baseUrl/programs?page=';
  static String course = '$baseUrl/courses?page=';
  static String subjectUrl = '$baseUrl/course-subject/course/';
  static String resetPassword = '$baseUrl/auth/reset';
  static String sendOtp = '$baseUrl/auth/forgot/otp';
  static String verifyOtp = '$baseUrl/auth/forgot/verify';
  static String chapters = '$baseUrl/chapters?page=';
  static String allChapters = '$baseUrl/chapters';
  static String topics = '$baseUrl/topics?page=';
  static String allTopics = '$baseUrl/topics';
  static String board = '$baseUrl/boards';
  static String schoolCollegeUrl = '$baseUrl/school-colleges';
  static String university = '$baseUrl/universities';
  static String boardQuestion = '$baseUrl/board-questions/board/';
  static String schoolCollegeQuestion = '$baseUrl/school-college-questions/school/';
  static String universityQuestion = '$baseUrl/university-questions/university/';
  static String subjectChpaterTopicQuestion = '$baseUrl/questions/subject/';
  static String chapterQuestion = '$baseUrl/questions/subject/';
  static String modelTests = '$baseUrl/model-tests?page=';
  static String modelTestQuestions = '$baseUrl/model-tests/';
  static String doubtClearQuestion = '$baseUrl/doubt-clear-questions';
  static String doubtQuestion = '$baseUrl/doubt-clear-questions?page=';
  static String examMaker = '$baseUrl/exam-maker';
  static String doubtAnswer = '$baseUrl/doubt-clear-answers/question/';
  static String medicalAdmissionProcess = '$baseUrl/admission-processes?page=';
  static String medicalNotice = '$baseUrl/admission-notices?page=';
  static String medicalCollege = '$baseUrl/medical-colleges?page=';
  static String liveExamResult = '$baseUrl/live-test-results/user/';
  static String allCourse = '$baseUrl/courses?page=1&limit=100000';
  static String banner = '$baseUrl/banners';
  static String flashCardQuestion = '$baseUrl/flashcards?subject_id=';
  static String allSubject = '$baseUrl/course-subject/course/';
  static String allSubjectWithoutCourseId = '$baseUrl/subjects';
  static String topicMnemonics = '$baseUrl/mnemonics/topic/';
  static String chapterMnemonics = '$baseUrl/mnemonics/chapter/';
  static String subjectMnemonics = '$baseUrl/mnemonics/subject/';
  static String referenceBook = '$baseUrl/book-refs/subject/';
  static String referenceBookQuestion = '$baseUrl/questions/topic/';
  static String studentProfile = '$baseUrl/auth/profile';
  static String studentProfileEdit = '$baseUrl/auth/profile';
  static String testResultSubmit = '$baseUrl/live-test-results';

} 