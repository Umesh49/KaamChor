import 'ServiceModel.dart';

class JobSeeker {
  final String userUuid;
  final String email;
  final String password;
  final String name;
  final String phone;
  final String aadharCardUrl;
  final String panCardUrl;
  final String professionalCertificateUrl;
  final String profileImageUrl;
  final String about;
  final String jobcompleted;
  final String rating;
  final List<ServiceModel> selectedServices;

  JobSeeker({
    required this.rating,
    required this.userUuid,
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
    required this.aadharCardUrl,
    required this.panCardUrl,
    required this.professionalCertificateUrl,
    required this.profileImageUrl,
    required this.about,
    required this.jobcompleted,
    required this.selectedServices,
  });

  factory JobSeeker.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? selectedServicesJson = json['selected_services'];

    return JobSeeker(
      userUuid: json['user_uuid'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      aadharCardUrl: json['aadhar_card'] ?? '',
      panCardUrl: json['pan_card'] ?? '',
      professionalCertificateUrl: json['professional_certificate'] ?? '',
      profileImageUrl: json['profileImage'] ?? '',
      about: json['about'] ?? '',
      selectedServices: selectedServicesJson != null
          ? selectedServicesJson
              .map((serviceJson) => ServiceModel.fromJson(serviceJson))
              .toList()
          : [],
      jobcompleted: json['jobcompleted'] ?? '',
      rating: json['rating'] ?? '',
    );
  }
}
