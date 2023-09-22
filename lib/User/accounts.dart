import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../rating.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 5.0),
            child: IconButton(
              icon: const Icon(Icons.mode_edit_outline_outlined),
              onPressed: () {},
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
              _buildStatInfo(),
              const Divider(thickness: 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextIcon(
                      Icons.location_on_outlined,
                      "Manage Address",
                      () {},
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.handshake_outlined,
                      "Register as Partner",
                      () {},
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
                    _buildTextIcon(
                        Icons.group_add_outlined, "Refer & Earn", () {}),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.settings_outlined,
                      "Settings",
                      () {},
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.star_rate,
                      "Rate the app",
                      () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return RatingPage(
                              questionText:
                                  "How satisfied are you with KaamChor?",
                              onFeedbackSubmit: (feedback) {},
                              extraText: '',
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 12),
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
                          fontSize: 18,
                        ),
                      ),
                      onTap: () {
                        Navigator.of(context)
                            .pushReplacementNamed('/signinPage');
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
        const CircleAvatar(
          radius: 60,
          backgroundImage: AssetImage("assets/images/vectors/1.png"),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Umesh Yadav",
              style: TextStyle(
                fontFamily: 'Roboto',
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
                    color: Colors.black45,
                    fontSize: 18,
                  ),
                ),
                RatingBar(
                  initialRating: 4.5,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemSize: 18,
                  ratingWidget: RatingWidget(
                    full: const Icon(Icons.star, color: Colors.amberAccent),
                    half: const Icon(
                      Icons.star_half,
                      color: Colors.amberAccent,
                    ),
                    empty: const Icon(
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

//Payment and Order
Widget _buildStatInfo() {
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
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              subtitle: const Text(
                "Orders",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black54,
                ),
              ),
              onTap: () {},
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
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              subtitle: const Text(
                "Wallet",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black54,
                ),
              ),
              onTap: () {},
            ),
          ),
        ),
      ],
    ),
  );
}

//ListTile Icon and Text
Widget _buildTextIcon(IconData icon, String text, VoidCallback? onTap) {
  return ListTile(
    leading: Icon(
      icon,
      size: 45,
      color: const Color(0xFF94DAC1),
    ),
    title: Text(
      text,
      style: const TextStyle(
        fontSize: 18,
      ),
    ),
    onTap: onTap,
  );
}
