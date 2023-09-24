import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kaamchor/constant/body.dart';
import 'package:kaamchor/constant/color.dart';
import 'package:provider/provider.dart';

import '../api/login.dart';
import '../selectionPage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

enum UserType { jobSeeker, serviceSeeker }

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login(BuildContext context) async {
    final loginService = LoginService();
    final userType =
        Provider.of<UserTypeProvider>(context, listen: false).userType;
    final email = emailController.text;
    final password = passwordController.text;

    try {
      if (email.isEmpty || password.isEmpty) {
        throw ('Please fill in both email and password fields.');
      }
      final response = await loginService.loginUser(userType, email, password);
      if (response == 'Login successful') {
        final routeName =
            userType == UserType.jobSeeker ? '/userNavBar' : '/serviceNavBar';
        Navigator.pushReplacementNamed(context, routeName);
      } else {
        throw (response);
      }
    } catch (error) {
      String errorMessage = 'An error occurred';

      if (error is String) {
        errorMessage = error;
      } else if (error is PlatformException) {
        errorMessage = 'Platform Error: ${error.message}';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/vector/repair.gif'),
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
          ),
          Container(
            height: 315,
            color: Colors.teal,
          ),
        ],
      ),
      bottomSheet: SizedBox(
        height: 350,
        child: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50.0),
              topRight: Radius.circular(50.0),
            ),
            color: Colors.white10,
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(
                  height: 30,
                ),
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(50),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    color: textBoxColor,
                    child: TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.fromLTRB(5, 10, 20, 10),
                        border: InputBorder.none,
                        hintText: "Email ID",
                      ),
                    ),
                  ),
                ),
                const Divider(height: 2),
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    color: textBoxColor,
                    child: TextFormField(
                      controller: passwordController,
                      keyboardType: TextInputType.text,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        contentPadding:
                            const EdgeInsets.fromLTRB(20, 10, 10, 10),
                        border: InputBorder.none,
                        hintText: "Password",
                        suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                          child: Icon(
                            isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    child: Text(
                      "Forgot Password?",
                      style: bodyTextStyle,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                  height: 50,
                  margin: const EdgeInsets.symmetric(horizontal: 60),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: ElevatedButton(
                    onPressed: () async {
                      await login(context);
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      backgroundColor: buttonColor,
                    ),
                    child: const Center(
                      child: Text(
                        'Sign in',
                        style: bodyTextStyle,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Center(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        const TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(
                            color: Color.fromRGBO(49, 39, 79, 6),
                            fontFamily: 'RobotoSlab',
                            fontSize: 16,
                          ),
                        ),
                        TextSpan(
                          text: "Create account",
                          style: urlTextStyle,
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              Navigator.of(context)
                                  .pushReplacementNamed('/userRegister');
                            },
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
