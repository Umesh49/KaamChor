import 'package:flutter/material.dart';

import '../../api/mainUrl.dart';
import '../../model/BookingData.dart';
import 'booking_status_card.dart';

class BookingCard extends StatelessWidget {
  final BookingData bookingData;

  const BookingCard(this.bookingData, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color cardColor = Colors.tealAccent;
    Color textColor = Colors.black;

    if (bookingData.status == 'cancelled') {
      cardColor = Colors.red;
      textColor = Colors.white;
    }

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black54),
      ),
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(5),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 90,
                width: 90,
                margin: const EdgeInsets.all(6),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  image: DecorationImage(
                    image:
                        NetworkImage('$apiUrl/${bookingData.serviceImageUrl}'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              BookingStatusCard(
                status: bookingData.status,
                bookingNumber: bookingData.trimmedBookingId,
                serviceName: bookingData.serviceName,
                amount: bookingData.amount,
                textColor: textColor,
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(10),
            ),
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                buildRow("Address", bookingData.address, textColor),
                const Divider(height: 2, thickness: 2),
                buildRow("Date & Time", bookingData.timeSlot, textColor),
                const Divider(height: 2, thickness: 2),
                buildRow(
                    "Service Provider", bookingData.jobSeekerName, textColor),
                const Divider(height: 2, thickness: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildRow(String title, String content, Color textColor) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Serif',
                color: textColor,
              ),
            ),
          ),
          Expanded(
            child: Text(
              content,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 16,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
