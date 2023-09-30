class JobSeekerUser {
  final String name;
  final String email;
  final String phone;
  final double rating;
  final String roomNo;
  final String societyName;
  final String roadName;
  final String pincode;
  final String landmark;
  final String about;
  final String profileImage;

  JobSeekerUser({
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

  factory JobSeekerUser.fromJson(Map<String, dynamic> json) {
    return JobSeekerUser(
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      rating: json['rating'],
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
