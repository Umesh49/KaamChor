import 'dart:convert';

import 'package:http/http.dart' as http;

import 'mainUrl.dart';

class RegistrationService {
  Future<Map<String, dynamic>> registerUser(String? userType, String name,
      String email, String phone, String password) async {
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
        final Map<String, dynamic> responseData = json.decode(response.body);
        final String message = responseData['message'];
        final String userUuid = responseData['user_uuid'];

        return {'message': message, 'user_uuid': userUuid};
      } else {
        return {'error': 'Register failed'};
      }
    } catch (e) {
      return {'error': 'Error occurred: $e'};
    }
  }
}
