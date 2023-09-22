import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/body.dart';
import 'package:kaamchor/constant/color.dart';

class ServiceBooking extends StatelessWidget {
  const ServiceBooking({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        title: Text(
          "Booking",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
        actions: [
          buildBell(context),
        ],
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.tealAccent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.black54),
            ),
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: 90,
                      width: 90,
                      margin: const EdgeInsets.all(6),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        image: const DecorationImage(
                          image: AssetImage("assets/images/vectors/aadhar.png"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    buildStatus(),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      buildRow("Address", "Bandra West Mumbai-400031"),
                      const Divider(height: 2, thickness: 2),
                      buildRow("Date & Time", "28 Aug 2022 22:44"),
                      const Divider(height: 2, thickness: 2),
                      buildRow("Customer", "Munna Bhai"),
                      const Divider(height: 2, thickness: 2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          buildButton('Accept'),
                          buildButton('Decline'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: SpeedDial(
        icon: Icons.filter_list,
        activeIcon: Icons.close,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        children: [
          SpeedDialChild(
            child: const Icon(Icons.access_time),
            backgroundColor: Colors.white,
            label: 'Pending',
            onTap: () {},
          ),
          SpeedDialChild(
            child: const Icon(Icons.check_circle),
            backgroundColor: Colors.green,
            label: 'Completed',
            onTap: () {},
          ),
          SpeedDialChild(
            child: const Icon(Icons.cancel),
            backgroundColor: Colors.red,
            label: 'Cancelled',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

Widget buildStatus() {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.all(5),
                  child: const Text(
                    "Pending",
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.red,
                      fontFamily: 'Serif',
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.all(5),
                  child: const Text(
                    "Package",
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.tealAccent,
                      fontFamily: 'Serif',
                    ),
                  ),
                ),
              ],
            ),
            const Column(
              children: [
                Text(
                  "#2911",
                  style: bodyTitleStyle,
                ),
              ],
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 2, horizontal: 5.0),
          child: Text(
            "Cleaning Home",
            style: titleTextStyle,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5.0),
          child: const Text(
            "300.00 Rs",
            style: bodyTextStyle,
          ),
        ),
      ],
    ),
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
          style: bodyTextStyle,
        ),
        Text(
          content,
          style: bodyTextStyle,
        ),
      ],
    ),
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
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
        onPressed: () {},
        child: Text(
          text,
          style: boldTextStyle,
        ),
      ),
    ),
  );
}

class CustomDropDown extends StatefulWidget {
  const CustomDropDown({Key? key}) : super(key: key);

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  String dropdownValue = 'All';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: DropdownButtonFormField(
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(15.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(15.0),
          ),
          filled: true,
          fillColor: Colors.tealAccent,
        ),
        dropdownColor: Colors.tealAccent,
        value: dropdownValue,
        onChanged: (String? newValue) {
          setState(() {
            dropdownValue = newValue!;
          });
        },
        items: <String>['All', 'Pending', 'Completed', 'Cancelled']
            .map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(
              value,
              style: bodyTextStyle,
            ),
          );
        }).toList(),
      ),
    );
  }
}
