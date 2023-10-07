import 'package:flutter/material.dart';

import '../../../constant/appbar.dart';
import '../../../constant/color.dart';

class ReferralHistory extends StatelessWidget {
  ReferralHistory({super.key});

  final List<String> referralHistory = [
    "Dholu - 2023-01-15",
    "Bholu - 2023-02-20",
    "Chacha Chaudhary - 2023-03-10",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          "Referral History",
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: referralHistory.length,
        itemBuilder: (context, index) {
          return _buildReferralItem(referralHistory[index]);
        },
      ),
    );
  }

  Widget _buildReferralItem(String referralInfo) {
    final parts = referralInfo.split(" - ");
    final friendName = parts[0];
    final joinedDate = parts[1];

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        title: Text(
          friendName,
          style: const TextStyle(
            fontSize: 18,
            fontFamily: 'Serif',
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          "Joined on: $joinedDate",
          style: const TextStyle(
            fontSize: 16,
            fontFamily: 'Serif',
            color: Colors.grey,
          ),
        ),
        trailing: const Icon(
          Icons.person,
          size: 36,
          color: Colors.teal,
        ),
      ),
    );
  }
}
