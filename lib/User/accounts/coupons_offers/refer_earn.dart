import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class ReferEarn extends StatelessWidget {
  const ReferEarn({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        centerTitle: true,
        title: Text(
          "Refer & Earn",
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildContent(),
              const Divider(thickness: 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextIcon(
                      Icons.person_add_outlined,
                      "Invite Friends",
                      () {
                        Navigator.pushNamed(context, '/inviteFriends');
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.monetization_on_outlined,
                      "Earn Rewards",
                      () {
                        Navigator.pushNamed(context, '/earnRewards');
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextIcon(
                      Icons.history,
                      "Referral History",
                      () {
                        Navigator.pushNamed(context, '/referralHistory');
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

  Widget _buildContent() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 5),
      child: Column(
        children: [
          // Add your "Refer & Earn" content here
          Text(
            "Refer your friends and earn rewards!",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 20,
              color: Colors.teal, // Teal color for the content text
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Share your referral code with friends and family to start earning rewards today.",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 16,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextIcon(IconData icon, String text, VoidCallback? onTap) {
    return ListTile(
      leading: Icon(
        icon,
        size: 45,
        color: bodyIconColor,
      ),
      title: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Serif',
          fontSize: 18,
          color: Colors.black,
        ),
      ),
      onTap: onTap,
    );
  }
}
