class ServiceSeeker {
  final String name;
  final String email;
  final String phone;
  final String roomNo;
  final double rating;
  final String societyName;
  final String roadName;
  final String pincode;
  final String landmark;
  final String about;
  final String profileImage;

  ServiceSeeker({
    required this.profileImage,
    required this.name,
    required this.email,
    required this.phone,
    required this.rating,
    required this.roomNo,
    required this.societyName,
    required this.roadName,
    required this.pincode,
    required this.landmark,
    required this.about,
  });

  factory ServiceSeeker.fromJson(Map<String, dynamic> json) {
    return ServiceSeeker(
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      rating: json['rating'] ?? 0.0,
      roomNo: json['room_no'],
      societyName: json['society_name'],
      roadName: json['road_name'],
      pincode: json['pincode'],
      landmark: json['landmark'],
      about: json['about'],
      profileImage: json['profileImage'],
    );
  }
}
