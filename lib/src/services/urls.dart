//---------------API-base url-------------

   String get baseUrl => 'http://16.170.208.6';
///-----------Auth Apis-----------------///

 String loginAgentURL = "$baseUrl/auth/agent/login/";
 String sendOTPURL = "$baseUrl/auth/user/send_otp/";
 String verifyOTPURL = "$baseUrl/auth/user/verify_otp/";
 String resetPasswordURL = "$baseUrl/auth/user/reset_password_otp/";
 String twilioTokenURL = "$baseUrl/temp/token/";


