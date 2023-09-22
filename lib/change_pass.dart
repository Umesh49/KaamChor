import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class ChangePass extends StatefulWidget {
  const ChangePass({super.key});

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

  void _showSnackBar({
    required String title,
    required String message,
    required ContentType contentType,
    required Color backgroundColor,
    required Color textColor,
  }) {
    final snackBar = SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        title: title,
        message: message,
        contentType: contentType,
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  void _changePassword() {
    final currentPassword = _currentPasswordController.text;
    final newPassword = _newPasswordController.text;
    final confirmPassword = _confirmPasswordController.text;

    final passwordRegExp = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
    );

    if (currentPassword.isEmpty ||
        newPassword.isEmpty ||
        confirmPassword.isEmpty) {
      _showSnackBar(
        title: 'Empty Password Field',
        message: 'Please fill in all password fields.',
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );

      _clearPasswordFields();
    } else if (newPassword == currentPassword) {
      _showSnackBar(
        title: 'Invalid Password',
        message: 'New password cannot be the same as the current password.',
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      _clearPasswordFields();
    } else if (newPassword != confirmPassword) {
      _showSnackBar(
        title: 'Password Mismatch',
        message:
            'The new passwords you entered do not match. Please try again.',
        contentType: ContentType.failure,
        backgroundColor: Colors.redAccent,
        textColor: Colors.white,
      );
      _clearPasswordFields();
    } else if (!passwordRegExp.hasMatch(newPassword)) {
      _showSnackBar(
        title: 'Invalid Password',
        message:
            'Password should be at least 8 characters, contain at least 1 special character, 1 uppercase letter, 1 lowercase letter, and 1 digit.',
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      _clearPasswordFields();
    } else {
      _showSnackBar(
        title: 'Password Changed',
        message: 'Your password has been successfully changed!',
        contentType: ContentType.success,
        backgroundColor: Colors.green,
        textColor: Colors.white,
      );
      _clearPasswordFields();
    }
  }

  void _closePasswordFields() {
    setState(() {
      _currentPasswordVisible = false;
      _newPasswordVisible = false;
      _confirmPasswordVisible = false;
    });
  }

  void _clearPasswordFields() {
    _currentPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          'Change Password',
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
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
                  onPressed: () {
                    _closePasswordFields();
                    _changePassword();
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: changePassForColor,
                    backgroundColor: changePassBackColor,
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

  void _toggleVisibility(PasswordField field) {
    setState(() {
      _currentPasswordVisible = field == PasswordField.current;
      _newPasswordVisible = field == PasswordField.newPassword;
      _confirmPasswordVisible = field == PasswordField.confirmPassword;
    });
  }

  // ...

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
