class JobSeekerHalfData {
  final String name;
  final double rating;
  final int jobcompleted;
  final String profileImage;
  final String user_uuid;

  JobSeekerHalfData({
    required this.name,
    required this.rating,
    required this.jobcompleted,
    required this.profileImage,
    required this.user_uuid,
  });

  factory JobSeekerHalfData.fromJson(Map<String, dynamic> json) {
    return JobSeekerHalfData(
      name: json['name'] ?? '',
      rating: json['rating'] ?? 0.0,
      jobcompleted: json['jobcompleted'] ?? 0,
      profileImage: json['profileImage'] ?? '',
      user_uuid: json['user_uuid'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'rating': rating,
      'jobcompleted': jobcompleted,
      'profileImage': profileImage,
      'user_uuid': user_uuid,
    };
  }
}
