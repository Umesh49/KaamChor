import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 20,
            ),
            const SizedBox(
              height: 20,
            ),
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
            Expanded(
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    buildInputField("Full Name", Icons.person),
                    const SizedBox(
                      height: 10,
                    ),
                    buildInputField("Email", Icons.email),
                    const SizedBox(
                      height: 10,
                    ),
                    buildInputField("Phone number", Icons.phone),
                    const SizedBox(
                      height: 10,
                    ),
                    buildInputField("Password", Icons.lock),
                    const SizedBox(
                      height: 10,
                    ),
                    buildInputField("Confirm Password", Icons.lock),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        buildSignInButton(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: SizedBox(
        height: 30,
        child: RichText(
          text: TextSpan(
            children: [
              const TextSpan(
                text: "Already have an account? ",
                style: TextStyle(
                  color: Color.fromRGBO(49, 39, 79, .6),
                  fontSize: 18,
                  fontFamily: 'RobotoSlab',
                ),
              ),
              TextSpan(
                text: "Login",
                style: const TextStyle(
                  color: Color(0xFF001FFF),
                  fontFamily: 'RobotoSlab',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                recognizer: TapGestureRecognizer()..onTap = () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInputField(String hintText, IconData icon) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topRight: Radius.circular(50),
        bottomLeft: Radius.circular(50),
      ),
      child: Container(
        padding: const EdgeInsets.all(10),
        color: const Color(0xFFDCF3EB),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Icon(icon),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: hintText,
                  hintStyle: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSignInButton() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFebf4f5),
            Color(0xFFb5c6e0),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: InkWell(
        onTap: () {},
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'SIGN IN',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF08023B),
                ),
              ),
              SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                size: 24,
                color: Color(0xFF08023B),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
