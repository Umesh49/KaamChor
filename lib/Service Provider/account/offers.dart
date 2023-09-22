import 'package:flutter/material.dart';
import 'package:kaamchor/constant/body.dart';

import '../../constant/appbar.dart';
import '../../constant/color.dart';

class Offers extends StatelessWidget {
  const Offers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        centerTitle: true,
        leading: buildBackButton(context),
        title: Text(
          "Offers",
          style: appBarTextStyle,
        ),
      ),
      body: const Center(
        child: Text(
          "Kaam toh kr pehle aake \nsidha  offers dhund raha\n aabhi se KaamChor ban raha hai",
          textAlign: TextAlign.center,
          style: boldTextStyle,
        ),
      ),
    );
  }
}
