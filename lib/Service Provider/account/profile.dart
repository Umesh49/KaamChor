import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 5.0),
            child: IconButton(
              icon: const Icon(Icons.mode_edit),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Container(
                  height: screenHeight * 0.2,
                  width: screenHeight * 0.2,
                  child: CircleAvatar(
                    radius: screenHeight * 0.2,
                    backgroundImage:
                        const AssetImage("assets/images/vectors/aadhar.png"),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Umesh Yadav",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.teal,
                  ),
                ),
                const Text(
                  "+91 8691847468",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.tealAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Provider Type:",
                            style: TextStyle(
                              color: Colors.black54,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            "Individual",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            "My Commission:",
                            style: TextStyle(
                              color: Colors.black54,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            "20%",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    height: screenWidth * 0.2,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.teal,
                    ),
                    child: CircleAvatar(
                      backgroundColor: Colors.teal,
                      radius: screenWidth * 0.06,
                      child: const Icon(
                        Icons.local_offer_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: const BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10),
                  topLeft: Radius.circular(10),
                ),
              ),
              child: Column(
                children: [
                  dataContainer(
                    Icons.document_scanner,
                    "Verify Your ID",
                    () {},
                  ),
                  dataContainer(
                    Icons.money,
                    "Taxes",
                    () {},
                  ),
                  dataContainer(
                    Icons.history,
                    "Wallet History",
                    () {},
                  ),
                  dataContainer(
                    Icons.lock,
                    "Change Password",
                    () {},
                  ),
                  dataContainer(
                    Icons.info,
                    "About",
                    () {},
                  ),
                  dataContainer(
                    Icons.notifications,
                    "Notifications",
                    () {
                      // Handle Notifications
                    },
                  ),
                  dataContainer(
                    Icons.local_offer,
                    "Offers",
                    () {
                      // Handle Offers
                    },
                  ),
                  dataContainer(
                    Icons.location_on,
                    "Service Address",
                    () {},
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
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
                color: Colors.white,
                size: 28,
              ),
              const SizedBox(
                width: 12,
              ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const Column(
            children: [
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 28,
              ),
            ],
          )
        ],
      ),
    ),
  );
}
