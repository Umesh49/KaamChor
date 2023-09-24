import 'package:http/http.dart' as http;

import 'mainUrl.dart';

class RegistrationService {
  Future<void> registerUser(String? userType, String name, String email,
      String phone, String password) async {
    try {
      var response = await http.post(
        Uri.parse('$apiUrl/signup/'),
        body: {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
          'user_type': userType,
        },
      );

      if (response.statusCode == 201) {
        print("Register successfully");
      } else {
        print('Register failed');
      }
    } catch (e) {
      print('Error occurred: $e');
    }
  }
}
