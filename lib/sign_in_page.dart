import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Container(
            height: 350,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/1.png'),
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
          Container(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const SizedBox(
                    height: 30,
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    color: const Color(0xFFDCF3EB),
                    child: const TextField(
                      decoration: InputDecoration(
                        fillColor: Colors.black38,
                        contentPadding: EdgeInsets.fromLTRB(20, 10, 20, 10),
                        border: InputBorder.none,
                        hintText: "Phone No.",
                        hintStyle: TextStyle(
                          color: Colors.grey, // Same color for both text boxes
                          fontFamily: 'RobotoSlab',
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 2),
                  Container(
                    padding: const EdgeInsets.all(10),
                    color: const Color(0xFFDCF3EB),
                    child: const TextField(
                      decoration: InputDecoration(
                        fillColor: Colors.black38,
                        contentPadding: EdgeInsets.fromLTRB(20, 10, 20, 10),
                        border: InputBorder.none,
                        hintText: "Password",
                        hintStyle: TextStyle(
                          color: Colors.grey, // Same color for both text boxes
                          fontFamily: 'RobotoSlab',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: null,
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontFamily: 'RobotoSlab',
                        ),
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
                      onPressed: () {
                        // Handle signup button press
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        backgroundColor: const Color(0xFFDCF3EB),
                      ),
                      child: const Center(
                        child: Text(
                          'SignUp',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFE7BACA),
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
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
                              color: Color.fromRGBO(49, 39, 79, .6),
                              fontFamily: 'RobotoSlab',
                            ),
                          ),
                          TextSpan(
                            text: "Create account",
                            style: const TextStyle(
                              color: Color(0xFF001FFF),
                              fontFamily: 'RobotoSlab',
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
