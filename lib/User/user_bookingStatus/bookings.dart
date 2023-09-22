import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class UserBooking extends StatelessWidget {
  const UserBooking({Key? key}) : super(key: key);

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
                      buildRow("Address", "Bandra West Mumbai-31"),
                      const Divider(height: 2, thickness: 2),
                      buildRow("Date & Time", "28 Aug 2022 22:44"),
                      const Divider(height: 2, thickness: 2),
                      buildRow("Service Provider", "Munna Bhai"),
                      const Divider(height: 2, thickness: 2),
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
                    color: Colors.red.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.all(5),
                  child: const Text(
                    "Pending",
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 17,
                      color: Colors.red,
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
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Serif',
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 2, horizontal: 5.0),
          child: Text(
            "Cleaning Home",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5.0),
          child: const Text(
            "300.00 Rs",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 18,
            ),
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
          style: const TextStyle(
            fontSize: 18,
            fontFamily: 'Serif',
          ),
        ),
        Text(
          content,
          style: const TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
          ),
        ),
      ],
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
            borderSide: BorderSide(color: Colors.black, width: 2),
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
              style: const TextStyle(
                fontSize: 18,
                fontFamily: 'Serif',
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
