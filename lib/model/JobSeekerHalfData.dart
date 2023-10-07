class JobSeekerHalfData {
  final String name;
  final double rating;
  final int jobCompleted;
  final String imagePath;

  JobSeekerHalfData({
    required this.name,
    required this.rating,
    required this.jobCompleted,
    required this.imagePath,
  });

  factory JobSeekerHalfData.fromJson(Map<String, dynamic> json) {
    return JobSeekerHalfData(
      name: json['name'] ?? '',
      rating: json['rating'] ?? 0.0,
      jobCompleted: json['jobCompleted'] ?? 0,
      imagePath: json['imagePath'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'rating': rating,
      'jobCompleted': jobCompleted,
      'imagePath': imagePath,
    };
  }
}
