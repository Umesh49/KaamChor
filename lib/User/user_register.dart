import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

import '../constant/appbar.dart';
import '../constant/color.dart';

class UserRegister extends StatefulWidget {
  const UserRegister({Key? key}) : super(key: key);

  @override
  State<UserRegister> createState() => _UserRegisterState();
}

class _UserRegisterState extends State<UserRegister> {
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        leading: buildBackButton(context),
        title: Text(
          "Create Account",
          style: appBarTextStyle,
        ),
      ),
      body: buildBody(),
      bottomSheet: buildBottomSheet(),
    );
  }

  Widget buildBottomSheet() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: Colors.teal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Already have an account? ",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'RobotoSlab',
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).pushNamed('/userLogin');
            },
            child: const Text(
              "Sign in",
              style: TextStyle(
                color: Color(0xFF001FFF),
                fontFamily: 'RobotoSlab',
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBody() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 28,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: Container(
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
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        buildSignInButton(context),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSignInButton(BuildContext context) {
    return Container(
      height: 50,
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
      child: InkWell(
        onTap: () {
          if (validateInputs(context)) {
            Navigator.of(context).pushNamed('/userHomepage');
          }
        },
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Sign up',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: buttonColor,
                ),
              ),
              SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                size: 24,
                color: buttonColor,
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
                style: const TextStyle(
                  color: textFieldText,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: hintText,
                  hintStyle: const TextStyle(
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
