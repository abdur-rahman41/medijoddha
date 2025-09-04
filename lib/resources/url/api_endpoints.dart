class ApiEndpoints {

  static String baseUrl = 'https://medijoddha.save71.net/api';
  static String signUp = '$baseUrl/auth/signup';
  static String signIn = '$baseUrl/auth/login';
  static String allProgram = '$baseUrl/programs?page=';
  static String allCourse = '$baseUrl/courses?page=';
  static String allSubject = '$baseUrl/course-subject?course_id=';
  static String resetPassword = '$baseUrl/auth/reset';

} 