import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kaamchor/model/ServicePaymentData.dart';

import '../../../Service Provider/account/about_section/about.dart';
import '../../../Service Provider/account/edit_profile.dart';
import '../../../Service Provider/home/notification.dart';
import '../../../Service Provider/home/wallet_history.dart';
import '../../../api/mainUrl.dart';
import '../../../change_pass.dart';
import '../../../constant/appbar.dart';
import '../../../constant/color.dart';
import '../../../rating.dart';
import '../../../static start pages/splash_screen.dart';
import '../../user_bookingStatus/bookings.dart';
import '../coupon_and_offers/main/coupon_offer_main.dart';
import '../refer_&_earn/refer_earn.dart';

class UserProfile extends StatefulWidget {
  final String uuid;
  final String userType;

  const UserProfile({
    Key? key,
    required this.uuid,
    required this.userType,
  }) : super(key: key);

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  Map<String, dynamic> userData = {};
  late ServicePaymentData servicePaymentData;
  @override
  void initState() {
    super.initState();
    fetchUserData(widget.uuid);
  }

  Future<void> fetchUserData(String uuid) async {
    final url = '$apiUrl/user/$uuid';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        setState(() {
          userData = json.decode(response.body);
        });
      } else {
        print('Failed to load user data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    String profileImageData = "$apiUrl/${userData['profileImage'] ?? ''}";
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        centerTitle: true,
        title: Text(
          "Profile",
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(
                Icons.edit,
                color: appBarIcons,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditProfile(uuid: widget.uuid),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12.0,
                  horizontal: 5,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage:
                          const AssetImage('assets/template/user.png'),
                      foregroundImage: NetworkImage(profileImageData),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userData['name'] ?? '',
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontWeight: FontWeight.bold,
                            fontSize: 26,
                            color: Colors.black,
                          ),
                        ),
                        Row(
                          children: [
                            const Text(
                              "Customer Rating:",
                              style: TextStyle(
                                fontFamily: 'Serif',
                                color: Colors.black45,
                                fontSize: 14,
                              ),
                            ),
                            RatingGenerator(
                              rating: userData['rating'] ?? 0.0,
                              size: 18.0,
                              starCount: 5,
                              star: Colors.amberAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(thickness: 2),
              IntrinsicHeight(
                child: Row(
                  children: [
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          title: Text(
                            userData['orders']?.toString() ?? '0',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Serif',
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          subtitle: const Text(
                            "Orders",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Serif',
                              fontSize: 18,
                              color: Colors.black54,
                            ),
                          ),
                          onTap: navigateToUserBooking,
                        ),
                      ),
                    ),
                    const VerticalDivider(
                      thickness: 2,
                    ),
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          title: Text(
                            userData['wallet']?.toString() ?? '0',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Serif',
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          subtitle: const Text(
                            "Wallet",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Serif',
                              fontSize: 18,
                              color: Colors.black54,
                            ),
                          ),
                          onTap: navigateToWalletHistory,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(thickness: 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildUserOptionItem(
                      Icons.location_on_outlined,
                      "Change Password",
                      navigateToChangePassword,
                    ),
                    const SizedBox(height: 12),
                    buildUserOptionItem(
                      Icons.local_offer_outlined,
                      "Notifications",
                      navigateToNotifications,
                    ),
                    const SizedBox(height: 12),
                    buildUserOptionItem(
                      Icons.local_offer_outlined,
                      "Coupons & Offers",
                      navigateToCouponsAndOffers,
                    ),
                    const SizedBox(height: 12),
                    buildUserOptionItem(
                      Icons.group_add_outlined,
                      "Refer & Earn",
                      navigateToReferAndEarn,
                    ),
                    const SizedBox(height: 12),
                    buildUserOptionItem(
                      Icons.settings_outlined,
                      "Settings",
                      navigateToSettings,
                    ),
                    const Divider(thickness: 2),
                    buildUserOptionItem(
                      Icons.power_settings_new_outlined,
                      "Log Out",
                      navigateToLogOut,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildUserOptionItem(IconData icon, String text, VoidCallback? onTap) {
    return ListTile(
      leading: Icon(
        icon,
        size: 45,
        color: Colors.tealAccent,
      ),
      title: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Serif',
          fontSize: 18,
        ),
      ),
      onTap: onTap,
    );
  }

  void navigateToUserBooking() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => UserBooking(
          userType: widget.userType,
          userUuid: widget.uuid,
        ),
      ),
    );
  }

  void navigateToWalletHistory() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => WalletHistory(
          uuid: widget.uuid,
        ),
      ),
    );
  }

  void navigateToChangePassword() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ChangePass(
          userType: widget.userType,
          uuid: widget.uuid,
        ),
      ),
    );
  }

  void navigateToNotifications() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Notifications(
          userType: widget.userType,
          uuid: widget.uuid,
        ),
      ),
    );
  }

  void navigateToCouponsAndOffers() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CouponAndOffer(),
      ),
    );
  }

  void navigateToReferAndEarn() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ReferEarn(),
      ),
    );
  }

  void navigateToSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const About(),
      ),
    );
  }

  void navigateToLogOut() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const SplashScreen(),
      ),
    );
  }
}
