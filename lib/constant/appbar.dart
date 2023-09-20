import 'package:flutter/material.dart';

import 'color.dart';

TextStyle appBarTextStyle = const TextStyle(
  color: appBarText,
  fontSize: 20,
  fontWeight: FontWeight.bold,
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
