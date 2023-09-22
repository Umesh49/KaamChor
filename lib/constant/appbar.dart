import 'package:flutter/material.dart';

import 'color.dart';

TextStyle appBarTextStyle = const TextStyle(
  fontFamily: 'Serif',
  fontWeight: FontWeight.bold,
  fontSize: 24,
  color: appBarText,
);

IconButton buildBackButton(BuildContext context) {
  return IconButton(
    onPressed: () {
      Navigator.of(context).pop();
    },
    icon: const Icon(
      Icons.arrow_back,
      color: appBarIcons,
      size: 25,
    ),
  );
}

Widget buildBell(BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.pushNamed(context, '/notifications');
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 20),
      child: Container(
        width: 30,
        height: 30,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/icons/bell.png"),
            fit: BoxFit.fitHeight,
          ),
        ),
      ),
    ),
  );
}
