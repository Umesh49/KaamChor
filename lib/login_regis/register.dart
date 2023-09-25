import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../api/register.dart';
import '../constant/appbar.dart';
import '../constant/body.dart';
import '../constant/color.dart';
import '../selectionPage.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({Key? key}) : super(key: key);

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  String? fullNameError;
  String? emailError;
  String? phoneNumberError;
  String? passwordError;
  String? confirmPasswordError;

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<bool> register(BuildContext context) async {
    final fullName = fullNameController.text;
    final email = emailController.text;
    final phoneNumber = phoneNumberController.text;
    final password = passwordController.text;
    final userType =
        Provider.of<UserTypeProvider>(context, listen: false).userType;
    final registrationService = RegistrationService();

    try {
      final response = await registrationService.registerUser(
          userType, fullName, email, phoneNumber, password);

      if (response['message'] == 'Registration successful') {
        final userUuid = response['user_uuid'];
        Provider.of<UserUuidProvider>(context, listen: false)
            .setUserUuid(userUuid);

        _showSnackBar(
          title: 'Success',
          message: 'Registration successful.',
          contentType: ContentType.success,
          backgroundColor: Colors.green,
        );

        return true;
      } else {
        _showSnackBar(
          title: 'Account Already Exists',
          message: '${response['error']}',
          contentType: ContentType.warning,
          backgroundColor: Colors.red,
        );

        return false;
      }
    } catch (error) {
      _showSnackBar(
        title: 'Error',
        message: 'An error occurred: $error',
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );

      return false;
    }
  }

  Future<void> handleRegistration(BuildContext context) async {
    final isValid = validateInputs(context);
    if (isValid) {
      final success = await register(context);
      if (success) {
        Navigator.of(context).pushReplacementNamed('/userLogin');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: bgColor,
        title: Text(
          "Create Account",
          style: appBarTextStyle,
        ),
      ),
      body: buildBody(),
      bottomSheet: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        color: Colors.teal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Already have an account? ",
              style: bodyTextStyle,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pushReplacementNamed('/userLogin');
              },
              child: const Text(
                "Sign in",
                style: urlTextStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Column(
                  children: [
                    SizedBox(
                      height: 12,
                      child: Container(
                        color: Colors.teal,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      color: Colors.teal,
                      child: const Text(
                        "Begin Your KaamChor Journey by Registering Your Account",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'Serif',
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 12,
                      child: Container(
                        color: Colors.teal,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          buildInputField(
                            "Full Name",
                            Icons.person,
                            fullNameController,
                            TextInputType.text,
                          ),
                          const SizedBox(height: 10),
                          buildInputField(
                            "Email",
                            Icons.email,
                            emailController,
                            TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 10),
                          buildInputField(
                            "Phone number",
                            Icons.phone,
                            phoneNumberController,
                            TextInputType.phone,
                          ),
                          const SizedBox(height: 10),
                          buildInputField(
                            "Password",
                            Icons.lock,
                            passwordController,
                            TextInputType.text,
                            isPassword: true,
                          ),
                          const SizedBox(height: 10),
                          buildInputField(
                            "Confirm Password",
                            Icons.lock,
                            confirmPasswordController,
                            TextInputType.text,
                            isPassword: true,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              buildSignInButton(context),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSignInButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Colors.tealAccent,
            bgColor,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: ElevatedButton(
        onPressed: () async {
          final isValid = validateInputs(context);
          if (isValid) {
            await handleRegistration(context);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Sign up",
                style: TextStyle(
                  color: buttonTextColor,
                  fontFamily: 'Serif',
                  fontSize: 18,
                ),
              ),
              SizedBox(width: 2),
              Icon(
                Icons.arrow_forward_rounded,
                size: 24,
                color: iconColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInputField(
    String hintText,
    IconData icon,
    TextEditingController controller,
    TextInputType keyboardType, {
    bool isPassword = false,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.all(10),
        color: bgColor,
        child: Row(
          children: [
            const SizedBox(width: 20),
            Icon(
              icon,
              color: iconColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                controller: controller,
                keyboardType: keyboardType,
                obscureText: isPassword,
                style: bodyTextStyle,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: hintText,
                  hintStyle: const TextStyle(
                    fontFamily: 'Serif',
                    color: Colors.black54,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool validateInputs(BuildContext context) {
    fullNameError = null;
    emailError = null;
    phoneNumberError = null;
    passwordError = null;
    confirmPasswordError = null;

    if (fullNameController.text.isEmpty) {
      fullNameError = "Full Name is required";
      _showSnackBar(
        title: 'Validation Error',
        message: fullNameError!,
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );
      return false;
    }

    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$');
    if (emailController.text.isEmpty) {
      emailError = "Email is required";
      _showSnackBar(
        title: 'Validation Error',
        message: emailError!,
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );
      return false;
    } else if (!emailRegex.hasMatch(emailController.text)) {
      emailError = "Invalid Email";
      _showSnackBar(
        title: 'Validation Error',
        message: emailError!,
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );
      return false;
    }

    if (phoneNumberController.text.isEmpty) {
      phoneNumberError = "Phone Number is required";
      _showSnackBar(
        title: 'Validation Error',
        message: phoneNumberError!,
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );
      return false;
    } else if (phoneNumberController.text.length != 10) {
      phoneNumberError = "Phone Number must have exactly 10 digits";
      _showSnackBar(
        title: 'Validation Error',
        message: phoneNumberError!,
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );
      return false;
    }

    final passwordRegex = RegExp(
        r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#$%^&*()_+])[A-Za-z0-9!@#$%^&*()_+]{8,}$');
    if (passwordController.text.isEmpty) {
      passwordError = "Password is required";
      _showSnackBar(
        title: 'Validation Error',
        message: passwordError!,
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );
      return false;
    } else if (!passwordRegex.hasMatch(passwordController.text)) {
      passwordError =
          "Password must contain at least 8 characters, including 1 uppercase, 1 lowercase, 1 special character, and 1 digit";
      _showSnackBar(
        title: 'Validation Error',
        message: passwordError!,
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );
      return false;
    }

    if (passwordController.text != confirmPasswordController.text) {
      confirmPasswordError = "Passwords do not match";
      _showSnackBar(
        title: 'Validation Error',
        message: confirmPasswordError!,
        contentType: ContentType.failure,
        backgroundColor: Colors.red,
      );
      return false;
    }

    return true;
  }

  void _showSnackBar({
    required String title,
    required String message,
    required ContentType contentType,
    required Color backgroundColor,
  }) {
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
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
}

class UserUuidProvider with ChangeNotifier {
  String? _userUuid;

  String? get userUuid => _userUuid;

  void setUserUuid(String uuid) {
    _userUuid = uuid;
    notifyListeners();
  }
}
