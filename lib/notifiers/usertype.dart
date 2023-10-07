import 'package:flutter/material.dart';

class UserTypeProvider extends ChangeNotifier {
  String userType = '';

  void setUserType(String type) {
    userType = type;
    notifyListeners();
  }
}
