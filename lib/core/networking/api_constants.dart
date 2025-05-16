class ApiConstants {
  static const String apiBaseUrl = 'https://d1b4-2c0f-f698-41c7-14de-f97a-f648-537a-54a6.ngrok-free.app/api/v1/';
  
  static const String signup = 'delivery-man/signup';
  static const String language = "/language";
  static const String login = "delivery-man/signin";
  static const String sendEmail = "delivery-man/create-otp";
  static const String verifyCode = "delivery-man/verify-otp-email";
  static const String newPassword = "delivery-man/reset-password";
  static const String getNotification = "delivery-man/get-notifications";
  static const String markAsRead = "delivery-man/mark-notification-as-read";

  static const String allOrders = "delivery-man/get-commands";
  static const String profits="delivery-man/get-profits";
}