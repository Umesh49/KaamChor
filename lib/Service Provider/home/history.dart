import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/body.dart';
import 'package:kaamchor/constant/color.dart';

class WalletHistory extends StatelessWidget {
  const WalletHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          "Wallet History",
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              child: const Column(
                children: [
                  BuildRow(
                    "Transfer",
                    "24 Jul, 2003",
                    "2000",
                    rupee,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BuildRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final IconData? iconData;

  const BuildRow(this.title, this.subtitle, this.amount, this.iconData,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: walletTitle,
                  ),
                  Text(
                    subtitle,
                    style: walletSubTitle,
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Text(
                amount,
                style: amountStyle,
              ),
              Icon(
                iconData,
                color: amountTextColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
