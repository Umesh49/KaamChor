import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kaamchor/User/orders%20&%20payments/schedule/schedule_address_card.dart';

import '../../../constant/appbar.dart';
import '../../../constant/color.dart';
import '../../../model/JobSeekerHalfData.dart';
import '../../../model/ServiceModel.dart';
import '../../../model/ServicePaymentData.dart';
import '../checkout.dart';

class SchedulePage extends StatefulWidget {
  final ServiceModel service;
  final JobSeekerHalfData jobSeekerHalfData;
  final String uuid;

  const SchedulePage({
    Key? key,
    required this.service,
    required this.uuid,
    required this.jobSeekerHalfData,
  }) : super(key: key);

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  final DateTime _selectedDate = DateTime.now();
  String selectedTimeSlot = "";
  int selectedDateIndex = 0;
  String currentAddress = '';

  void updateAddress(String newAddress) {
    setState(() {
      currentAddress = newAddress;
    });
  }

  void navigateToCheckOutPage() {
    if (selectedTimeSlot.isEmpty || currentAddress.isEmpty) {
      _showAddressErrorPopup(context);
    } else {
      final selectedDate = _selectedDate.add(Duration(days: selectedDateIndex));
      final dayFormat = DateFormat('dd');
      final monthFormat = DateFormat('MMM');
      final yearFormat = DateFormat('yy');
      final dayOfWeekFormat = DateFormat('EEE');

      final selectedTime = selectedTimeSlot;
      final selectedDateFormatted = dayFormat.format(selectedDate);
      final selectedDay = int.parse(dayFormat.format(selectedDate));
      final selectedMonth = monthFormat.format(selectedDate);
      final selectedYear = int.parse(yearFormat.format(selectedDate));
      final selectedDayOfWeek = dayOfWeekFormat.format(selectedDate);

      final servicePaymentData = ServicePaymentData(
        service: widget.service,
        jobSeekerData: JobSeekerHalfData(
          name: widget.jobSeekerHalfData.name,
          rating: widget.jobSeekerHalfData.rating,
          imagePath: widget.jobSeekerHalfData.imagePath,
          jobCompleted: widget.jobSeekerHalfData.jobCompleted,
        ),
        uuid: widget.uuid,
        selectedTimeSlot: selectedTime,
        selectedAddress: currentAddress,
        selectedDate: selectedDateFormatted,
        selectedDay: selectedDay,
        selectedMonth: selectedMonth,
        selectedYear: selectedYear,
        selectedDayOfWeek: selectedDayOfWeek,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (BuildContext context) => CheckoutPage(
            uuid: widget.uuid,
            servicePaymentData: servicePaymentData,
          ),
        ),
      );
    }
  }

  void _showTimeSlotErrorPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.error_outline,
                  color: Colors.red,
                  size: 48,
                ),
                const SizedBox(height: 16),
                const Text(
                  "Time Slot Selection Required",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Please ensure you have selected a time slot before proceeding with your request.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    primary: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Text(
                      'OK',
                      style: TextStyle(
                        fontFamily: 'Serif',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAddressErrorPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.error_outline,
                  color: Colors.red,
                  size: 48,
                ),
                const SizedBox(height: 16),
                const Text(
                  "Address Not Provided",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Please make sure you have entered your complete address before proceeding with your request.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Text(
                      'OK',
                      style: TextStyle(
                        fontFamily: 'Serif',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title, double fontSize) {
    return Container(
      color: Colors.teal,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GestureDetector(
          onTap: () {
            if (currentAddress.isEmpty) {
              _showAddressErrorPopup(context);
            }
          },
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: fontSize,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateSelection() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 15,
        itemBuilder: (context, index) {
          final currentDate = _selectedDate.add(Duration(days: index + 1));
          final dateText = DateFormat('dd').format(currentDate);
          final monthText = DateFormat('MMM').format(currentDate);
          final dayText = DateFormat('EEE').format(currentDate).substring(0, 3);
          final isSelected = index == selectedDateIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedDateIndex = index;
                selectedTimeSlot = "";
              });
            },
            child: Container(
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color:
                    isSelected ? const Color(0xFFDCF3EB) : Colors.transparent,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                children: [
                  Text(
                    dateText,
                    style: TextStyle(
                      fontFamily: 'Serif',
                      color: isSelected ? Colors.teal[400] : Colors.black,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    monthText,
                    style: TextStyle(
                      fontFamily: 'Serif',
                      color: isSelected ? Colors.teal[400] : Colors.black,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    dayText,
                    style: TextStyle(
                      fontFamily: 'Serif',
                      color: isSelected ? Colors.teal[400] : Colors.black,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTimeSlotRow(List<String> timeSlots) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: timeSlots.map((timeSlot) {
        final isSelected = selectedTimeSlot == timeSlot;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 4),
          child: SizedBox(
            width: 180,
            height: 50,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color?>(
                  isSelected ? const Color(0xFFDCF3EB) : Colors.white,
                ),
                shape: MaterialStateProperty.all<OutlinedBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              onPressed: () {
                setState(() {
                  selectedTimeSlot = timeSlot;
                });
              },
              child: Center(
                child: Text(
                  timeSlot,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    color: isSelected ? Colors.teal[400] : Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget bottomCheckout() {
    final servicePrice = widget.service.price;
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 70,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black12, Colors.teal],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        '\u20B9 $servicePrice',
                        style: const TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        'Total amount',
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 17,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {
                    if (selectedTimeSlot.isEmpty) {
                      _showTimeSlotErrorPopup(context);
                    } else if (currentAddress.isEmpty) {
                      _showAddressErrorPopup(context);
                    } else {
                      navigateToCheckOutPage();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    surfaceTintColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.tealAccent, Colors.black54],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "Checkout",
                      style: TextStyle(
                        fontFamily: 'Serif',
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        title: Text(
          "Schedule Service",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        leading: buildBackButton(context),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            _buildSectionTitle(
              "When do you prefer to schedule your service?",
              20,
            ),
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            _buildDateSelection(),
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            _buildSectionTitle(
              "What time would you prefer the service provider to arrive?",
              18,
            ),
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            Column(
              children: [
                _buildTimeSlotRow(['7:00 - 10:00', '10:00 - 13:00']),
                _buildTimeSlotRow(['13:00 - 16:00', '16:00 - 19:00']),
                _buildTimeSlotRow(['19:00 - 22:00', '22:00 - 1:00']),
              ],
            ),
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            GestureDetector(
              child: ScheduleAddressCard(
                initialAddress: currentAddress,
                onSave: updateAddress,
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: bottomCheckout(),
    );
  }
}
