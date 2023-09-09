import 'package:flutter/material.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
          ),
          margin: EdgeInsets.all(6),
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              buildRow("Address", "Bandra West Mumbai-400031"),
              const Divider(height: 2, thickness: 2),
              buildRow("Date & Time", "28 Aug 2022 22:44"),
              const Divider(height: 2, thickness: 2),
              buildRow("Customer", "Munna Bhai"),
              const Divider(height: 2, thickness: 2),
              buildButtons(),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildRow(String title, String content) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
            ),
          ),
          Text(
            content,
            style: const TextStyle(
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        buildButton('Accept'),
        buildButton('Decline'),
      ],
    );
  }

  Widget buildButton(String text) {
    return Expanded(
      child: Container(
        height: 60,
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFC0E9DB),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: ElevatedButton(
          style: ButtonStyle(
            backgroundColor:
                MaterialStateProperty.all<Color>(Colors.transparent),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
          ),
          onPressed: () {},
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
