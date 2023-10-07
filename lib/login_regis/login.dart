import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:kaamchor/User/navigation_bar/user_navBar.dart';
import 'package:kaamchor/constant/body.dart';
import 'package:kaamchor/constant/color.dart';
import 'package:kaamchor/login_regis/register.dart';
import 'package:provider/provider.dart';

import '../Service Provider/service_navBar.dart';
import '../api/login.dart';
import '../notifiers/usertype.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin(BuildContext context) async {
    final isValid = _validateInputs();
    if (isValid) {
      await _login(context);
    }
  }

  void _navigateToDestinationPage(
      BuildContext context, Widget destinationScreen) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => destinationScreen),
    );
  }

  bool _validateInputs() {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showSnackBar(
        title: 'Validation Error',
        message: 'Please fill in all fields.',
        backgroundColor: Colors.orange,
        contentType: ContentType.failure,
      );
      return false;
    }
    return true;
  }

  Future<void> _login(BuildContext context) async {
    final loginService = LoginService();
    final email = _emailController.text;
    final password = _passwordController.text;
    final userTypeProvider =
        Provider.of<UserTypeProvider>(context, listen: false);
    final userType = userTypeProvider.userType;

    try {
      final response = await loginService.loginUser(userType, email, password);
      if (response['message'] == 'Login successful') {
        final serverUuid = response['user_uuid'];
        Widget destinationScreen;
        if (userType == "jobSeeker") {
          destinationScreen = ServiceNavBar(
            uuid: serverUuid,
            userType: userType,
          );
        } else if (userType == "serviceSeeker") {
          destinationScreen = UserNavBar(
            uuid: serverUuid,
            userType: userType,
          );
        } else {
          throw 'Invalid userType';
        }
        _navigateToDestinationPage(context, destinationScreen);
      } else {
        throw response['message'];
      }
    } catch (error) {
      _showSnackBar(
        title: 'Invalid Credentials',
        message: 'The email or password you entered is incorrect.',
        backgroundColor: Colors.red,
        contentType: ContentType.failure,
      );
    }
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
                      controller: _emailController,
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
                      controller: _passwordController,
                      keyboardType: TextInputType.text,
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                        contentPadding:
                            const EdgeInsets.fromLTRB(20, 10, 10, 10),
                        border: InputBorder.none,
                        hintText: "Password",
                        suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                          child: Icon(
                            _isPasswordVisible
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
                      _handleLogin(context);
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
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const RegistrationPage(),
                                ),
                              );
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
