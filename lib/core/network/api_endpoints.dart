class ApiEndpoints {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String users = '/users';
  
  static String getUser(int id) => '$users/$id';
}
