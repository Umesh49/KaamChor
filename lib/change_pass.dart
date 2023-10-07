import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';
import 'package:kaamchor/static%20start%20pages/splash_screen.dart';

import 'api/mainUrl.dart';

class ChangePass extends StatefulWidget {
  final String userType;
  final String uuid;

  const ChangePass({
    super.key,
    required this.userType,
    required this.uuid,
  });

  @override
  State<ChangePass> createState() => _ChangePassState();
}

enum PasswordField {
  current,
  newPassword,
  confirmPassword,
}

class _ChangePassState extends State<ChangePass> {
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _currentPasswordVisible = false;
  bool _newPasswordVisible = false;
  bool _confirmPasswordVisible = false;

  void _toggleVisibility(PasswordField field) {
    setState(() {
      _currentPasswordVisible = field == PasswordField.current;
      _newPasswordVisible = field == PasswordField.newPassword;
      _confirmPasswordVisible = field == PasswordField.confirmPassword;
    });
  }

  Future<void> _changePassword() async {
    final currentPassword = _currentPasswordController.text;
    final newPassword = _newPasswordController.text;
    final confirmPassword = _confirmPasswordController.text;
    const complexityPattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    final RegExp regex = RegExp(complexityPattern);

    if (currentPassword.isEmpty ||
        newPassword.isEmpty ||
        confirmPassword.isEmpty) {
      _showSnackBar('Error', 'Please fill in all password fields', Colors.red);
      return;
    }

    if (!regex.hasMatch(newPassword)) {
      _showSnackBar(
        'Error',
        'Password must be at least 8 characters long and contain at least 1 uppercase letter, 1 lowercase letter, 1 number, and 1 special character',
        Colors.red,
      );
      return;
    }

    if (newPassword != confirmPassword) {
      _showSnackBar('Error', 'New password and confirm password do not match',
          Colors.red);
      return;
    }

    const baseUrl = '$apiUrl/change_password/';
    final response = await http.post(
      Uri.parse(baseUrl),
      body: {
        'uuid': widget.uuid,
        'user_type': widget.userType,
        'current_password': currentPassword,
        'new_password': newPassword,
      },
    );

    if (response.statusCode == 200) {
      _showSnackBar(
          'Success',
          'Password changed successfully.\n Please log in again.',
          Colors.green);
      _clearPasswordFields();

      await Future.delayed(const Duration(seconds: 3));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => SplashScreen(),
        ),
      );
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      final responseData = json.decode(response.body);
      final message = responseData['message'];
      _showSnackBar('Error', message, Colors.red);
    } else {
      _showSnackBar('Error', 'An error occurred', Colors.red);
    }
  }

  void _clearPasswordFields() {
    _currentPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();
  }

  void _showSnackBar(String title, String message, Color backgroundColor) {
    final snackBar = SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: backgroundColor,
      content: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: 'Serif',
        ),
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        centerTitle: true,
        backgroundColor: appBarColor,
        title: Text(
          'Change Password',
          style: appBarTextStyle,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Password should be at least 8 characters long, contain at least 1 special character, 1 uppercase letter, 1 lowercase letter, and 1 digit.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Serif',
                color: Colors.black54,
                fontSize: 16.0,
              ),
            ),
            const SizedBox(height: 16.0),
            _buildPasswordField(
              controller: _currentPasswordController,
              labelText: 'Current Password',
              isVisible: _currentPasswordVisible,
              onToggleVisibility: () {
                _toggleVisibility(PasswordField.current);
              },
            ),
            const SizedBox(height: 12.0),
            _buildPasswordField(
              controller: _newPasswordController,
              labelText: 'New Password',
              isVisible: _newPasswordVisible,
              onToggleVisibility: () {
                _toggleVisibility(PasswordField.newPassword);
              },
            ),
            const SizedBox(height: 12.0),
            _buildPasswordField(
              controller: _confirmPasswordController,
              labelText: 'Confirm Password',
              isVisible: _confirmPasswordVisible,
              onToggleVisibility: () {
                _toggleVisibility(PasswordField.confirmPassword);
              },
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: _changePassword,
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: appBarColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    minimumSize: const Size(150, 50),
                  ),
                  child: const Text(
                    'Change Password',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16.0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String labelText,
    required bool isVisible,
    required VoidCallback onToggleVisibility,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: !isVisible,
      style: const TextStyle(
        fontFamily: 'Serif',
      ),
      decoration: InputDecoration(
        labelText: labelText,
        hintStyle: const TextStyle(
          fontFamily: 'Serif',
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        suffixIcon: IconButton(
          icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off),
          onPressed: onToggleVisibility,
        ),
      ),
    );
  }
}
