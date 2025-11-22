class AppConstants {
  static const String baseUrl = "https://www.pqstec.com/InvoiceApps/Values/";
  static const String imageBaseUrl = "https://www.pqstec.com/InvoiceApps/";

  static const String userName = "admin@gmail.com";
  static const String password = "admin1234";
  static const String comId = "1";

  // API Endpoints
  static const String loginEndpoint = "LogIn";
  static const String customerListEndpoint = "GetCustomerList";

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userDataKey = 'user_data';

  // Pagination
  static const int defaultPageSize = 20;
  static const int initialPage = 1;
}