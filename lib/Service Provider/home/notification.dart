import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';

import '../../constant/body.dart';
import '../../constant/color.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          "Notifications",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
        actions: const [
          Padding(
            padding: EdgeInsets.only(
              right: 20,
            ),
            child: Icon(
              Icons.filter_list_outlined,
              color: appBarIcons,
            ),
          ),
        ],
      ),
      body: ListView(
        shrinkWrap: true,
        children: [
          InkWell(
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    height: 60,
                    width: 60,
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage("assets/images/vectors/aadhar.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Booking Confirmed", style: notiTitleTextStyle),
                      Text(
                        "Raju will be notified about the booking.",
                        style: notiSubTitleTextStyle,
                      ),
                    ],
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
