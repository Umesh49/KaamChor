import 'package:flutter/material.dart';
import 'package:kaamchor/Service%20Provider/bookings.dart';
import 'package:kaamchor/Service%20Provider/cash_balance.dart';
import 'package:kaamchor/Service%20Provider/earnings.dart';
import 'package:kaamchor/Service%20Provider/history.dart';
import 'package:kaamchor/Service%20Provider/homepage.dart';
import 'package:kaamchor/Service%20Provider/notification.dart';
import 'package:kaamchor/User/user_login.dart';
import 'package:kaamchor/User/user_register.dart';
import 'package:kaamchor/completed/accounts.dart';
import 'package:kaamchor/splash_screen.dart';
import 'package:kaamchor/start_page.dart';

import 'completed/coupon_offer.dart';
import 'otp_verify.dart';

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
      case '/splashScreen':
        return SplashScreen();
      case '/startPage':
        return StartPage();
      case '/userRegister':
        return UserRegister();
      case '/userLogin':
        return const UserLogin();
      case '/accountPage':
        return AccountPage();
      case '/todaysEarning':
        return CashBalance();
      case '/bookings':
        return ServiceBooking();
      case '/monthlyWage':
        return EarningList();
      case '/wallet':
        return WalletHistory();
      case '/notifications':
        return Notifications();
      case '/couponPage':
        return CouponPage();
      case '/spHomePage':
        return SpHomePage();
      case '/otpPage':
        return const OTP();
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
