import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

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
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
                icon: const Icon(Icons.mode_edit_outline_outlined),
                onPressed: () {}),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 12.0, horizontal: 5),
              child: Expanded(
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage("assets/images/1.png"),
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
                                full: const Icon(Icons.star,
                                    color: Colors.amberAccent),
                                half: const Icon(
                                  Icons.star_half,
                                  color: Colors.amberAccent,
                                ),
                                empty: const Icon(Icons.star_border,
                                    color: Colors.black12),
                              ),
                              onRatingUpdate: (double value) {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const ListTile(
              leading: Icon(
                Icons.email_outlined,
                size: 26,
                color: Colors.black26,
              ),
              title: Text(
                "umesh24703@gmail.com",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black45,
                ),
              ),
            ),
            const ListTile(
              leading: Icon(
                Icons.local_phone_outlined,
                size: 26,
                color: Colors.black26,
              ),
              title: Text(
                "+91 869184XXXX",
                style: TextStyle(
                  color: Colors.black45,
                  fontSize: 18,
                ),
              ),
            ),
            const Divider(thickness: 2),
            const IntrinsicHeight(
              child: Row(
                children: [
                  Flexible(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: ListTile(
                        title: Text(
                          textAlign: TextAlign.center,
                          "0",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          textAlign: TextAlign.center,
                          "Orders",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ),
                  ),
                  VerticalDivider(
                    thickness: 2,
                  ),
                  Flexible(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: ListTile(
                        title: Text(
                          textAlign: TextAlign.center,
                          "320",
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          textAlign: TextAlign.center,
                          "Wallet",
                          style: TextStyle(fontSize: 18, color: Colors.black54),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(thickness: 2),
            const SizedBox(height: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  const ListTile(
                    leading: Icon(
                      Icons.location_on_outlined,
                      size: 45,
                      color: Color(0xFF94DAC1),
                    ),
                    title: Text(
                      "Manage Address",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  const ListTile(
                    leading: Icon(
                      Icons.handshake_outlined,
                      size: 45,
                      color: Color(0xFF94DAC1),
                    ),
                    title: Text(
                      "Register As Partner",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const ListTile(
                    leading: Icon(
                      Icons.local_offer_outlined,
                      size: 45,
                      color: Color(0xFF94DAC1),
                    ),
                    title: Text(
                      "Refer & Earn ",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const ListTile(
                    leading: Icon(
                      Icons.settings_outlined,
                      size: 45,
                      color: Color(0xFF94DAC1),
                    ),
                    title: Text(
                      "Help & Support",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    leading: const Icon(
                      Icons.star_rate_outlined,
                      size: 45,
                      color: Color(0xFF94DAC1),
                    ),
                    title: const Text(
                      "Rate the App",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                    onTap: () {},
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
                      "Logout",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
