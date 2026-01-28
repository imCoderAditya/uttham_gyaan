class AnalyticsEvents {
  // Auth flow
  static const loginAttempt = 'login_attempt';
  static const loginSuccess = 'login_success';
  static const loginFailed = 'login_failed';
  static const logout = 'logout';
  static const forgotPasswordSuccess = 'forgot_password_success';
  static const changePasswordSuccess = 'change_password_success';


  // Registration
  static const registerSuccess = 'register_success';

  // Course
  static const courseOpened = 'course_opened';
  static const videoStarted = 'video_started';
  static const videoCompleted = 'video_completed';
  static const quizSubmitted = 'quiz_submitted';

  // Payment
  static const paymentInitiated = 'payment_initiated';
  static const paymentSuccess = 'payment_success';
  static const paymentFailed = 'payment_failed';

  // Errors
  static const apiError = 'api_error';
}
