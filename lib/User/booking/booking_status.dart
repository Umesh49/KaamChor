import 'package:flutter/material.dart';
import 'package:kaamchor/api/fetch_services.dart';
import 'package:kaamchor/model/BookingData.dart';

import '../../constant/appbar.dart';
import 'booking_details_page.dart';

class BookingStatus extends StatefulWidget {
  final String uuid;
  final String userType;
  final BookingData bookingData;
  final String status;

  const BookingStatus({
    Key? key,
    required this.uuid,
    required this.userType,
    required this.bookingData,
    required this.status,
  }) : super(key: key);

  @override
  State<BookingStatus> createState() => _BookingStatusState();
}

class _BookingStatusState extends State<BookingStatus> {
  bool isCancelled = false;
  String cancellationReason = '';
  final CancelBookingService cancelBooking = CancelBookingService();

  @override
  void initState() {
    super.initState();
    if (widget.bookingData.status == 'cancelled') {
      isCancelled = true;
    }
  }

  Future<void> _showCancellationPopup() async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Cancel Booking',
            style: TextStyle(
              fontSize: 20,
              color: Colors.teal,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text(
                'Are you sure you want to cancel this booking?',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Reason for Cancellation',
                ),
                onChanged: (reason) {
                  setState(() {
                    cancellationReason = reason;
                  });
                },
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),
            ),
            TextButton(
              onPressed: () async {
                await cancelBooking.cancelBooking(widget.bookingData.bookingId);
                setState(() {
                  isCancelled = true;
                });
                Navigator.of(context).pop();
                cancelBooking.showCancellationNotification();
              },
              child: const Text(
                'Yes',
                style: TextStyle(
                  color: Colors.teal,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          "Booking Status",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: isCancelled ? Colors.red : Colors.teal,
      ),
      body: SingleChildScrollView(
        child: BookingDetailsCard(
          bookingData: widget.bookingData,
          isCancelled: isCancelled,
          cancellationReason: cancellationReason,
        ),
      ),
      bottomNavigationBar: !isCancelled
          ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _showCancellationPopup,
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.all(16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: const Text(
                    'Cancel Booking',
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}
