import 'package:flutter/material.dart';
import 'package:kaamchor/Service%20Provider/account/document.dart';
import 'package:kaamchor/Service%20Provider/account/offers.dart';
import 'package:kaamchor/Service%20Provider/account/profile.dart';
import 'package:kaamchor/Service%20Provider/account/service_address.dart';
import 'package:kaamchor/Service%20Provider/account/taxes.dart';
import 'package:kaamchor/Service%20Provider/home/bookings.dart';
import 'package:kaamchor/Service%20Provider/home/cash_balance.dart';
import 'package:kaamchor/Service%20Provider/home/earnings.dart';
import 'package:kaamchor/Service%20Provider/home/history.dart';
import 'package:kaamchor/Service%20Provider/home/homepage.dart';
import 'package:kaamchor/Service%20Provider/home/notification.dart';
import 'package:kaamchor/User/accounts/user_profile.dart';
import 'package:kaamchor/User/checkout.dart';
import 'package:kaamchor/User/user_bookingStatus/bookings.dart';
import 'package:kaamchor/User/user_bookingStatus/serviceDetailsPage.dart';
import 'package:kaamchor/User/user_navBar.dart';
import 'package:kaamchor/change_pass.dart';
import 'package:kaamchor/schedule.dart';
import 'package:kaamchor/selectionPage.dart';
import 'package:kaamchor/splash_screen.dart';
import 'package:kaamchor/start_page.dart';

import 'Service Provider/account/about_section/about.dart';
import 'Service Provider/account/about_section/privacy_policy.dart';
import 'Service Provider/account/about_section/terms_conditions.dart';
import 'Service Provider/account/edit_profile.dart';
import 'Service Provider/navigationbar.dart';
import 'Service Provider/payments.dart';
import 'User/accounts/coupons_offers/earn_rewards.dart';
import 'User/accounts/coupons_offers/invite_friends.dart';
import 'User/accounts/coupons_offers/refer_earn.dart';
import 'User/accounts/coupons_offers/referral_history.dart';
import 'User/coupon_offer.dart';
import 'login_regis/login.dart';
import 'login_regis/register.dart';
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
        return RegistrationPage();
      case '/userLogin':
        return LoginPage();
      case '/accountPage':
        return UserProfile();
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
      case '/spProfilePage':
        return ServiceProfile();
      case '/serviceAddress':
        return ServiceAddress();
      case '/offersPage':
        return Offers();
      case '/changePass':
        return ChangePass();
      case '/documentPage':
        return Document();
      case '/payments':
        return Payments();
      case '/referEarn':
        return ReferEarn();
      case '/serviceNavBar':
        return ServiceNavBar();
      case '/userNavBar':
        return const UserNavBar();
      case '/selectionPage':
        return const SelectionPage();
      case '/inviteFriends':
        return InviteFriends();
      case '/earnRewards':
        return EarnRewards();
      case '/referralHistory':
        return ReferralHistory();
      case '/userBooking':
        return UserBooking();
      case '/taxesPage':
        return TaxesPage();
      case '/schedulePage':
        return SchedulePage();
      case '/serviceDetails':
        return ServiceDetailsPage();
      case '/checkOutPage':
        return CheckoutPage();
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
