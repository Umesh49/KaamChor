import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 60,
            child: const Text(
              "Create Account",
              style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic),
            ),
          ),
          Center(
            child: Container(
              color: Colors.white,
              margin: const EdgeInsets.all(15),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    buildInputField("Enter Name", Icons.person),
                    SizedBox(height: 10),
                    buildInputField("Email", Icons.email),
                    SizedBox(height: 10),
                    buildInputField("Phone number", Icons.phone),
                    SizedBox(height: 10),
                    buildInputField("Password", Icons.lock),
                    SizedBox(height: 10),
                    buildInputField("Confirm Password", Icons.lock),
                  ],
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal[400],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'Sign In',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          RichText(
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
                      fontWeight: FontWeight.bold),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildInputField(String hintText, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(50),
          bottomLeft: Radius.circular(50),
        ),
        child: Container(
          padding: const EdgeInsets.all(10),
          color: const Color(0xFFDCF3EB),
          child: Row(
            children: [
              const SizedBox(width: 2),
              Icon(icon),
              const SizedBox(width: 20),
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
      ),
    );
  }
}
