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
}
