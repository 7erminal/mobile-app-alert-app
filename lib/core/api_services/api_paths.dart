class ApiPaths{
  static const ecobankBaseUrl = "https://digital.ecobank.com";

  // API
  static const apiBaseUrl = "$ecobankBaseUrl/service-trend/v1";

  // Chatbot
  static const chatBaseUrl = "https://bca8-156-0-80-37.ngrok-free.app";
  static const chatUrl = "$chatBaseUrl/api/v1/chat/";

  // Data bundles
  // Get analysis
  static const getAnalysis = "$apiBaseUrl/service-trend-analysis/";

  // Get notifications
  static const getNotifications = "$apiBaseUrl/get-notifications/";

  // static String customerAccountHistory({required String accountNumber}) => "$apiBaseUrl/get-customer-account-history/$accountNumber";
}