import 'package:flutter/material.dart';
import 'package:kaamchor/Service%20Provider/account/about_section/about.dart';
import 'package:kaamchor/Service%20Provider/account/document.dart';
import 'package:kaamchor/Service%20Provider/account/offers.dart';
import 'package:kaamchor/Service%20Provider/account/service_address.dart';
import 'package:kaamchor/Service%20Provider/account/taxes.dart';
import 'package:kaamchor/Service%20Provider/home/notification.dart';
import 'package:kaamchor/Service%20Provider/home/wallet_history.dart';
import 'package:kaamchor/change_pass.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import '../../api/fetch_services.dart';
import '../../api/mainUrl.dart';
import '../../constant/body.dart';
import '../../model/ServicePaymentData.dart';
import '../../static start pages/splash_screen.dart';

class ServiceProfile extends StatefulWidget {
  final String userUuid;
  final String userType;

  const ServiceProfile({
    required this.userUuid,
    required this.userType,
    Key? key,
  }) : super(key: key);

  @override
  State<ServiceProfile> createState() => _ServiceProfileState();
}

class _ServiceProfileState extends State<ServiceProfile> {
  Map<String, dynamic> userData = {};
  late ServicePaymentData servicePaymentData;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    final userDataFetcher = UserDataFetcher();
    final fetchedData = await userDataFetcher.fetchUserData(widget.userUuid);

    setState(() {
      userData = fetchedData;
    });
  }

  @override
  Widget build(BuildContext context) {
    String profileImageData = "$apiUrl/${userData['profileImage'] ?? ''}";
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        backgroundColor: appBarColor,
        title: Text(
          "Profile",
          style: appBarTextStyle,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 220,
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.tealAccent,
                            width: 4,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 80,
                          backgroundImage:
                              const AssetImage("assets/template/user.png"),
                          foregroundImage: NetworkImage(profileImageData),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(userData['name'] ?? '', style: profileNameTextStyle),
                    Text(userData['phone'] ?? '', style: profileNumTextStyle),
                  ],
                ),
              ),
              const Divider(),
              buildSection("General", [
                dataContainer(
                  Icons.document_scanner,
                  "Verify Your ID",
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => VerifyDocument(
                          uuid: widget.userUuid,
                        ),
                      ),
                    );
                  },
                ),
                dataContainer(
                  Icons.lock,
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
              ]),
              const Divider(),
              buildSection("Financial", [
                dataContainer(
                  Icons.money,
                  "Taxes",
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const TaxesPage(),
                      ),
                    );
                  },
                ),
                dataContainer(
                  Icons.history,
                  "Wallet History",
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            WalletHistory(uuid: widget.userUuid),
                      ),
                    );
                  },
                ),
              ]),
              const Divider(),
              buildSection("Notifications", [
                dataContainer(
                  Icons.notifications,
                  "Notifications",
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => Notifications(
                            userType: widget.userType, uuid: widget.userUuid),
                      ),
                    );
                  },
                ),
              ]),
              const Divider(),
              buildSection("Offers", [
                dataContainer(
                  Icons.local_offer,
                  "Offers",
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const Offers(),
                      ),
                    );
                  },
                ),
              ]),
              const Divider(),
              buildSection("Service Address", [
                dataContainer(
                  Icons.location_on,
                  "Service Address",
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const ServiceAddress(),
                      ),
                    );
                  },
                ),
              ]),
              const Divider(),
              buildSection("Settings", [
                dataContainer(
                  Icons.info_sharp,
                  "About",
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const About(),
                      ),
                    );
                  },
                ),
              ]),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) => const SplashScreen(),
          ));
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
