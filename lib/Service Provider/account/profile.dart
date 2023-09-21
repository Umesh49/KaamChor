import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import '../../constant/body.dart';

class ServiceProfile extends StatelessWidget {
  const ServiceProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        backgroundColor: appBarColor,
        title: Text(
          "Profile",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 5.0),
            child: IconButton(
              icon: const Icon(
                Icons.mode_edit,
                color: appBarIcons,
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/editProfile');
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              buildProfileInfo(),
              const Divider(),
              buildSection("General", [
                dataContainer(
                  Icons.document_scanner,
                  "Verify Your ID",
                  () {
                    Navigator.pushNamed(context, '/documentPage');
                  },
                ),
                dataContainer(
                  Icons.lock,
                  "Change Password",
                  () {
                    Navigator.pushNamed(context, '/changePass');
                  },
                ),
              ]),
              const Divider(),
              buildSection("Financial", [
                dataContainer(
                  Icons.money,
                  "Taxes",
                  () {
                    Navigator.pushNamed(context, '/taxesPage');
                  },
                ),
                dataContainer(
                  Icons.history,
                  "Wallet History",
                  () {
                    Navigator.pushNamed(context, '/wallet');
                  },
                ),
              ]),
              const Divider(),
              buildSection("Notifications", [
                dataContainer(
                  Icons.notifications,
                  "Notifications",
                  () {
                    Navigator.pushNamed(context, '/notifications');
                  },
                ),
              ]),
              const Divider(),
              buildSection("Offers", [
                dataContainer(
                  Icons.local_offer,
                  "Offers",
                  () {
                    Navigator.pushNamed(context, '/offersPage');
                  },
                ),
              ]),
              const Divider(),
              buildSection("Service Address", [
                dataContainer(
                  Icons.location_on,
                  "Service Address",
                  () {
                    Navigator.pushNamed(context, '/serviceAddress');
                  },
                ),
              ]),
              const Divider(),
              buildSection("Settings", [
                dataContainer(
                  Icons.info_sharp,
                  "About",
                  () {
                    Navigator.pushNamed(context, '/aboutPage');
                  },
                ),
              ]),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/splashScreen');
        },
        backgroundColor: Colors.red,
        elevation: 10,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.logout,
          color: Colors.white,
        ),
      ),
    );
  }
}

Widget buildProfileInfo() {
  return Container(
    height: 200,
    child: const Column(
      children: [
        Expanded(
          child: CircleAvatar(
            radius: 100,
            backgroundImage: AssetImage(
              "assets/images/vectors/aadhar.png",
            ),
          ),
        ),
        SizedBox(height: 16),
        Text("Umesh Yadav", style: profileNameTextStyle),
        Text("+91 8691847468", style: profileNumTextStyle),
      ],
    ),
  );
}

Widget buildSection(String sectionTitle, List<Widget> items) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        sectionTitle,
        style: profileTitleTextStyle,
      ),
      const SizedBox(height: 8),
      Column(children: items),
    ],
  );
}

Widget dataContainer(
  IconData icons,
  String title,
  VoidCallback onTap,
) {
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                icons,
                color: profileIconColor,
                size: 28,
              ),
              const SizedBox(
                width: 12,
              ),
              Text(title, style: profileTextStyle),
            ],
          ),
          const Column(
            children: [
              Icon(
                Icons.arrow_forward_ios,
                color: profileIconColor,
                size: 28,
              ),
            ],
          )
        ],
      ),
    ),
  );
}
