import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kaamchor/Service%20Provider/account/about_section/about.dart';
import 'package:kaamchor/Service%20Provider/home/history.dart';
import 'package:kaamchor/User/accounts/coupon_and_offers/coupon_offer_main.dart';
import 'package:kaamchor/User/accounts/refer_&_earn/refer_earn.dart';
import 'package:kaamchor/User/user_bookingStatus/bookings.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';
import 'package:kaamchor/rating.dart';
import 'package:kaamchor/splash_screen.dart';

import '../../Service Provider/account/edit_profile.dart';
import '../../Service Provider/home/notification.dart';
import '../../api/mainUrl.dart';
import '../../change_pass.dart';

class UserProfile extends StatefulWidget {
  final String userUuid;
  final String userType;

  const UserProfile({
    super.key,
    required this.userUuid,
    required this.userType,
  });

  @override
  State<UserProfile> createState() => _UserProfileState();
}

Future<Map<String, dynamic>> fetchUserData(String userUuid) async {
  final response =
      await http.get(Uri.parse('$apiUrl/serviceseeker/$userUuid/'));

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to load user data');
  }
}

class _UserProfileState extends State<UserProfile> {
  @override
  Widget build(BuildContext context) {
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
                    builder: (context) => const EditProfile(),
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
              FutureBuilder<Map<String, dynamic>>(
                future: fetchUserData(widget.userUuid),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else if (snapshot.hasError || snapshot.data == null) {
                    return const Text('Error: Failed to load user data');
                  } else {
                    final userData = snapshot.data!;
                    final userImage = userData['profileImage'];
                    final userName = userData['name'];
                    final userRating =
                        double.tryParse(userData['rating'] ?? '0.0') ?? 0.0;

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12.0, horizontal: 5),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 56,
                            backgroundImage:
                                const AssetImage('assets/template/user.png'),
                            foregroundImage: NetworkImage('$apiUrl$userImage'),
                          ),
                          const SizedBox(width: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                userName,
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
                                    rating: userRating,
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
                    );
                  }
                },
              ),
              const Divider(thickness: 2),
              IntrinsicHeight(
                child: Row(
                  children: [
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          title: const Text(
                            "32",
                            textAlign: TextAlign.center,
                            style: TextStyle(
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
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => UserBooking(
                                  userType: widget.userType,
                                  userUuid: widget.userUuid,
                                ),
                              ),
                            );
                          },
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
                          title: const Text(
                            "320",
                            textAlign: TextAlign.center,
                            style: TextStyle(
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
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => const WalletHistory(),
                              ),
                            );
                          },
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
                    _buildTextIcon(
                      Icons.location_on_outlined,
                      "Change Password",
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => ChangePass(
                              userType: widget.userType,
                              uuid: widget.userUuid,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.local_offer_outlined,
                      "Notifications",
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => Notifications(
                              userType: widget.userType,
                              uuid: widget.userUuid,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.local_offer_outlined,
                      "Coupons & Offers",
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const CouponAndOffer(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.group_add_outlined,
                      "Refer & Earn",
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ReferEarn(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.settings_outlined,
                      "Settings",
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const About(),
                          ),
                        );
                      },
                    ),
                    const Divider(thickness: 2),
                    ListTile(
                      leading: const Icon(
                        Icons.power_settings_new_outlined,
                        size: 45,
                        color: Colors.red,
                      ),
                      title: const Text(
                        "Log Out",
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 18,
                        ),
                      ),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const SplashScreen(),
                          ),
                        );
                      },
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

  Widget _buildTextIcon(IconData icon, String text, VoidCallback? onTap) {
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
}
