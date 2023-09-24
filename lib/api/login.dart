import 'dart:convert';

import 'package:http/http.dart' as http;

import '../api/mainUrl.dart';

class LoginService {
  Future<String> loginUser(
      String userType, String email, String password) async {
    final baseUrl = Uri.parse('$apiUrl/login/');

    try {
      final Map<String, dynamic> data = {
        'user_type': userType, // Dynamic value
        'email': email, // Dynamic value
        'password': password, // Dynamic value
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

        return message;
      } else {
        return 'An error occurred. Please try again later.';
      }
    } catch (error) {
      return 'An error occurred. Please check your internet connection and try again.';
    }
  }
}
