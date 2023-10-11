import 'JobSeekerHalfData.dart';
import 'ServiceModel.dart';

class ServicePaymentData {
  final ServiceModel service;
  final JobSeekerHalfData jobSeekerData;
  final String uuid;
  final String selectedTimeSlot;
  final String selectedAddress;
  final String selectedDate;
  final int selectedDay;
  final String selectedDayOfWeek;
  final String selectedMonth;
  final int selectedYear;

  ServicePaymentData({
    required this.service,
    required this.jobSeekerData,
    required this.uuid,
    required this.selectedTimeSlot,
    required this.selectedAddress,
    required this.selectedDate,
    required this.selectedDay,
    required this.selectedDayOfWeek,
    required this.selectedMonth,
    required this.selectedYear,
  });

  factory ServicePaymentData.fromJson(Map<String, dynamic> json) {
    final service = ServiceModel.fromJson(json['service'] ?? {});
    final jobSeekerData =
        JobSeekerHalfData.fromJson(json['jobSeekerData'] ?? {});

    return ServicePaymentData(
      service: service,
      jobSeekerData: jobSeekerData,
      uuid: json['uuid'] ?? '',
      selectedTimeSlot: json['selectedTimeSlot'] ?? '',
      selectedAddress: json['selectedAddress'] ?? '',
      selectedDate: json['selectedDate'] ?? '',
      selectedDay: json['selectedDay'] ?? 0,
      selectedDayOfWeek: json['selectedDayOfWeek'] ?? '',
      selectedMonth: json['selectedMonth'] ?? '',
      selectedYear: json['selectedYear'] ?? 0,
    );
  }
}
