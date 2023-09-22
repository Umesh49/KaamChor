import 'package:flutter/material.dart';

import '../../constant/body.dart';

class EarningList extends StatelessWidget {
  const EarningList({Key? key});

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
        title: const Text(
          "Earning List",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Serif',
          ),
        ),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 6,
              horizontal: 10,
            ),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  color: Colors.grey, // Border color
                ),
              ),
              color: Colors.tealAccent,
              child: Column(
                children: [
                  const PaymentData(),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: Colors.grey, // Border color
                        ),
                      ),
                      child: const Column(
                        children: [
                          BuildRow("Amount", "1000", rupee),
                          BuildRow("Date", "24 Jul, 2003", null),
                        ],
                      ),
                    ),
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
  final String content;
  final IconData? iconData;

  const BuildRow(this.title, this.content, this.iconData, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontFamily: 'Serif',
            ),
          ),
          Row(
            children: [
              Text(
                content,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.teal,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (iconData != null)
                Padding(
                  padding: const EdgeInsets.only(left: 2),
                  child: Icon(
                    iconData,
                    color: Colors.teal,
                    size: 20,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class PaymentData extends StatelessWidget {
  const PaymentData({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Payment Method",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Serif',
            ),
          ),
          Text(
            "Bank",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
              fontFamily: 'Serif',
            ),
          ),
        ],
      ),
    );
  }
}
