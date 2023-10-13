import 'JobSeekerModel.dart';
import 'ServiceModel.dart';
import 'ServiceSeekerModel.dart';

class BookingData {
  final String bookingId;
  final String amount;
  final String address;
  final String timeSlot;
  final ServiceModel? service;
  final ServiceSeeker? serviceSeeker;
  final JobSeeker? jobSeeker;
  final String status;
  final String serviceName;
  final String jobSeekerName;
  final String serviceImageUrl;

  BookingData({
    required this.bookingId,
    required this.amount,
    required this.address,
    required this.timeSlot,
    required this.service,
    required this.serviceSeeker,
    required this.jobSeeker,
    required this.status,
    required this.serviceName,
    required this.jobSeekerName,
    required this.serviceImageUrl,
  });

  factory BookingData.fromJson(Map<String, dynamic> json) {
    String bookingId = json['booking_id'] ?? '0';
    bookingId = bookingId.length >= 5 ? bookingId.substring(0, 5) : bookingId;
    return BookingData(
      bookingId: bookingId,
      amount: json['amount'] ?? 'N/A',
      address: json['address'] ?? 'N/A',
      timeSlot: json['time_slot'] ?? 'N/A',
      service: json['service'] != null
          ? ServiceModel.fromJson(json['service'])
          : null,
      serviceSeeker: json['service_seeker'] != null
          ? ServiceSeeker.fromJson(json['service_seeker'])
          : null,
      jobSeeker: json['job_seeker'] != null
          ? JobSeeker.fromJson(json['job_seeker'])
          : null,
      status: json['status'] ?? '',
      serviceName: json['service_name'] ?? 'N/A',
      jobSeekerName: json['job_seeker_name'] ?? 'N/A',
      serviceImageUrl: json['service_ImageUrl'] ?? 'N/A',
    );
  }
}
