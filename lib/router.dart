import 'package:flutter/material.dart';
import 'package:kaamchor/Service%20Provider/account/about.dart';
import 'package:kaamchor/Service%20Provider/account/privacy_policy.dart';
import 'package:kaamchor/Service%20Provider/account/service_address.dart';
import 'package:kaamchor/Service%20Provider/account/terms_conditions.dart';
import 'package:kaamchor/Service%20Provider/home/bookings.dart';
import 'package:kaamchor/Service%20Provider/home/cash_balance.dart';
import 'package:kaamchor/Service%20Provider/home/earnings.dart';
import 'package:kaamchor/Service%20Provider/home/history.dart';
import 'package:kaamchor/Service%20Provider/home/homepage.dart';
import 'package:kaamchor/Service%20Provider/home/notification.dart';
import 'package:kaamchor/User/user_login.dart';
import 'package:kaamchor/User/user_register.dart';
import 'package:kaamchor/completed/accounts.dart';
import 'package:kaamchor/splash_screen.dart';
import 'package:kaamchor/start_page.dart';

import 'Service Provider/account/edit_profile.dart';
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
      case '/editProfile':
        return EditProfile();
      case '/serviceAddress':
        return ServiceAddress();
      case '/privacyPage':
        return PrivacyPolicy();
      case '/termsPage':
        return TermsCondition();
      case '/aboutPage':
        return const About();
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
