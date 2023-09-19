import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Service Address',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Password should be at least 8 characters long, contain at least 1 special character, 1 uppercase letter, 1 lowercase letter, and 1 digit.',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 14.0,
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
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Text(
                        'Change Password',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 16.0,
                        ),
                      ),
                      Icon(Icons.arrow_forward_outlined),
                    ],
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

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String labelText,
    required bool isVisible,
    required VoidCallback onToggleVisibility,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: !isVisible,
      decoration: InputDecoration(
        labelText: labelText,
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
