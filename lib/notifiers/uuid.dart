import 'package:flutter/material.dart';

class UserUuidProvider with ChangeNotifier {
  String? _userUuid;
  String? get userUuid => _userUuid;
  void setUserUuid(String uuid) {
    _userUuid = uuid;
    notifyListeners();
  }
}
