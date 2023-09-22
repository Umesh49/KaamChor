import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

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
                Navigator.pushNamed(context, '/editProfile');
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
              _buildProfileInfo(),
              const Divider(thickness: 2),
              _buildStatInfo(context),
              const Divider(thickness: 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextIcon(
                      Icons.location_on_outlined,
                      "Change Password",
                      () {
                        Navigator.pushNamed(context, '/changePass');
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.local_offer_outlined,
                      "Notifications",
                      () {
                        Navigator.pushNamed(context, '/notifications');
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.local_offer_outlined,
                      "Coupons & Offers",
                      () {
                        Navigator.pushNamed(context, '/couponPage');
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(Icons.group_add_outlined, "Refer & Earn",
                        () {
                      Navigator.pushNamed(context, '/referEarn');
                    }),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.settings_outlined,
                      "Settings",
                      () {
                        Navigator.pushNamed(context, '/aboutPage');
                      },
                    ),
                    const Divider(thickness: 2),
                    ListTile(
                      leading: const Icon(
                        Icons.power_settings_new_outlined,
                        size: 45,
                        color: Colors.red,
                      ),
                      title: Text(
                        "Log Out",
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 18,
                        ),
                      ),
                      onTap: () {
                        Navigator.of(context)
                            .pushReplacementNamed('/splashScreen');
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
}

// Profile, Name , Ratings
Widget _buildProfileInfo() {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 5),
    child: Row(
      children: [
        CircleAvatar(
          radius: 56,
          backgroundImage: AssetImage("assets/images/vectors/1.png"),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Umesh Yadav",
              style: TextStyle(
                fontFamily: 'Serif',
                fontWeight: FontWeight.bold,
                fontSize: 26,
                color: Colors.black,
              ),
            ),
            Row(
              children: [
                Text(
                  "Customer Rating:",
                  style: TextStyle(
                    fontFamily: 'Serif',
                    color: Colors.black45,
                    fontSize: 14,
                  ),
                ),
                RatingBar(
                  initialRating: 4.5,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemSize: 18,
                  ratingWidget: RatingWidget(
                    full: Icon(Icons.star, color: Colors.amberAccent),
                    half: Icon(
                      Icons.star_half,
                      color: Colors.amberAccent,
                    ),
                    empty: Icon(
                      Icons.star_border,
                      color: Colors.black12,
                    ),
                  ),
                  onRatingUpdate: (double value) {},
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}

// Payment and Order
Widget _buildStatInfo(BuildContext context) {
  return IntrinsicHeight(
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
                Navigator.pushNamed(context, '/userBooking');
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
                Navigator.pushNamed(context, '/wallet');
              },
            ),
          ),
        ),
      ],
    ),
  );
}

// ListTile Icon and Text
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
