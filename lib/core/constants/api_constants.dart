class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://www.superheroapi.com/api.php';
   static const String apiKey = 'fd6adf298bc4e941db475a2c94211d40';

     // Timeouts
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);

  // Endpoints
  static String searchEndpoint(String name) => '/$apiKey/search/$name';


}
