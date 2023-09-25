import 'dart:convert';

import 'package:http/http.dart' as http;

import 'mainUrl.dart';

class LoginService {
  final String url = '$apiUrl/login/';

  Future<Map<String, dynamic>> loginUser(
      String userType, String email, String password) async {
    final Uri baseUrl = Uri.parse(url);

    try {
      final Map<String, dynamic> data = {
        'email': email,
        'password': password,
        'user_type': userType,
      };

      final response = await http.post(
        baseUrl,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final String message = responseData['message'];
        final String userUuid = responseData['user_uuid'];
        return {'message': message, 'user_uuid': userUuid};
      }
    } catch (error) {
      return {
        'message':
            'An error occurred. Please check your internet connection and try again.'
      };
    }
    return {
      'message': 'An unexpected error occurred.',
    };
  }
}
