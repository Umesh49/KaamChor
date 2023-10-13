class Address {
  String roomNo;
  String societyName;
  String roadName;
  String pincode;
  String landmark;
  bool isCurrent;

  Address({
    required this.roomNo,
    required this.societyName,
    required this.roadName,
    required this.pincode,
    required this.landmark,
    this.isCurrent = false,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      roomNo: json['roomNo'],
      societyName: json['societyName'],
      roadName: json['roadName'],
      pincode: json['pincode'],
      landmark: json['landmark'],
      isCurrent: json['isCurrent'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'roomNo': roomNo,
      'societyName': societyName,
      'roadName': roadName,
      'pincode': pincode,
      'landmark': landmark,
      'isCurrent': isCurrent,
    };
  }
}
