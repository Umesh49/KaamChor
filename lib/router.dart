import 'package:flutter/material.dart';
import 'package:kaamchor/sign_in_page.dart';
import 'package:kaamchor/start_page.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (context) {
        return _getPage(settings.name);
      },
    );
  }

  static Widget _getPage(routeName) {
    switch (routeName) {
      case '/startPage':
        return const StartPage();
      case '/signinPage':
        return const SignInPage();
      default:
        return _errorPage(routeName);
    }
  }

  static Widget _errorPage(routeName) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: Center(
        child: Text('Page "$routeName" Not Found'),
      ),
    );
  }
}
