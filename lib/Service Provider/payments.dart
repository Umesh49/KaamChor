import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/body.dart';
import 'package:kaamchor/constant/color.dart';

class Payments extends StatefulWidget {
  const Payments({Key? key}) : super(key: key);

  @override
  State<Payments> createState() => _PaymentsState();
}

class _PaymentsState extends State<Payments> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        title: Text(
          "Payments",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
        actions: [
          buildBell(context),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(),
              ),
              child: Column(
                children: [
                  CustomerData(),
                  const Divider(
                    height: 2,
                    color: Colors.black,
                  ),
                  buildRow("Payment ID", "#598", null),
                  horizontalDivider(),
                  buildRow("Payment Status", "Paid", null),
                  horizontalDivider(),
                  buildRow("Payment Method", "Wallet", null),
                  horizontalDivider(),
                  buildRow("Amount", "10", rupee),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget horizontalDivider() {
  return const Padding(
    padding: EdgeInsets.symmetric(horizontal: 15),
    child: Divider(height: 2, thickness: 2),
  );
}

Widget buildRow(String title, String content, IconData? iconData) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontFamily: 'Serif', fontSize: 18, color: Colors.black54),
        ),
        Row(
          children: [
            Text(
              content,
              style: const TextStyle(
                  fontFamily: 'Serif', fontSize: 18, color: Colors.black54),
            ),
            if (iconData != null)
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Icon(
                  iconData,
                  color: Colors.black54,
                  size: 20,
                ),
              ),
          ],
        ),
      ],
    ),
  );
}

Widget CustomerData() {
  return Container(
    decoration: const BoxDecoration(
      color: Colors.tealAccent,
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(10),
        topLeft: Radius.circular(10),
      ),
    ),
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
    child: const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Umesh Yadav",
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "#54322",
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
      ],
    ),
  );
}
