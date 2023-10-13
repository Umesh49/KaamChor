import 'package:kaamchor/model/JobSeekerModel.dart';
import 'package:kaamchor/model/ServiceModel.dart';
import 'package:kaamchor/model/ServiceSeekerModel.dart';

class PaymentData {
  final String paymentId;
  final int orderID;
  final String amount;
  final String address;
  final String timeSlot;
  final ServiceModel? service;
  final ServiceSeeker? serviceSeeker;
  late JobSeeker? jobSeeker;
  final String status;
  final String serviceName;
  PaymentData({
    required this.paymentId,
    required this.orderID,
    required this.amount,
    required this.address,
    required this.timeSlot,
    required this.service,
    required this.serviceSeeker,
    required this.jobSeeker,
    required this.status,
    required this.serviceName,
  });

  factory PaymentData.fromJson(Map<String, dynamic> json) {
    return PaymentData(
      paymentId: json['payment_id'] ?? '',
      orderID: json['order_id'] ?? '',
      amount: json['amount'] ?? 0,
      address: json['address'] ?? '',
      timeSlot: json['time_slot'] ?? '',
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
    );
  }
}
