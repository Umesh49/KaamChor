import 'package:flutter/material.dart';
import 'package:kaamchor/User/booking/filter_speed_dail.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import '../../api/fetch_services.dart';
import '../../model/BookingData.dart';
import 'booking_card.dart';
import 'booking_status.dart';

class UserBooking extends StatefulWidget {
  final String uuid;
  final String userType;
  late String selectedStatus;

  UserBooking({
    Key? key,
    required this.userType,
    required this.uuid,
    required this.selectedStatus,
  }) : super(key: key);

  @override
  State<UserBooking> createState() => _UserBookingState();
}

class _UserBookingState extends State<UserBooking> {
  final BookingFetch bookingFetch = BookingFetch();
  List<BookingData> bookingDataList = [];

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  Future<void> _loadBookings() async {
    final data = await bookingFetch.fetchBookings(widget.uuid);
    setState(() {
      bookingDataList = data;
    });
  }

  Future<void> _refreshData() async {
    await _loadBookings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Booking",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: Column(
          children: [
            Expanded(
              child: _buildBookingList(),
            ),
          ],
        ),
      ),
      floatingActionButton: SpeedDialFilter(
        onChanged: (String value) {
          setState(() {
            widget.selectedStatus = value;
          });
        },
      ),
    );
  }

  Widget _buildBookingList() {
    final filteredBookingDataList = widget.selectedStatus == 'All'
        ? bookingDataList
        : bookingDataList
            .where((bookingData) =>
                bookingData.status.toLowerCase() ==
                widget.selectedStatus.toLowerCase())
            .toList();
    filteredBookingDataList
        .sort((a, b) => b.lastUpdated.compareTo(a.lastUpdated));

    return filteredBookingDataList.isEmpty
        ? const Center(
            child: Text(
              'No booking data found.',
              style: TextStyle(fontFamily: 'Serif'),
            ),
          )
        : ListView.builder(
            itemCount: filteredBookingDataList.length,
            itemBuilder: (context, index) {
              final bookingData = filteredBookingDataList[index];
              return GestureDetector(
                onTap: () => _navigateToBookingStatus(bookingData),
                child: BookingCard(bookingData),
              );
            },
          );
  }

  void _navigateToBookingStatus(BookingData bookingData) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BookingStatus(
          status: bookingData.status,
          userType: 'serviceSeeker',
          uuid: widget.uuid,
          bookingData: bookingData,
        ),
      ),
    );
  }
}
