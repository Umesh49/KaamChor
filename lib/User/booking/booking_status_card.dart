import 'package:flutter/material.dart';

class BookingStatusCard extends StatelessWidget {
  final String status;
  final String bookingNumber;
  final String serviceName;
  final String amount;
  final Color textColor;

  const BookingStatusCard({
    Key? key,
    required this.status,
    required this.bookingNumber,
    required this.serviceName,
    required this.amount,
    required this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: statusColor(status),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    margin: const EdgeInsets.all(5),
                    padding: const EdgeInsets.all(5),
                    child: Text(
                      status,
                      style: const TextStyle(
                        fontFamily: 'Serif',
                        fontSize: 17,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    '#$bookingNumber',
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Serif',
                      color:
                          statusColor(status) == Colors.white70.withOpacity(0.6)
                              ? Colors.white
                              : Colors.teal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5.0),
            child: Text(
              serviceName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5.0),
            child: Text(
              '$amount \u20B9',
              style: const TextStyle(
                fontFamily: 'Serif',
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildRow(String title, String content, Color textColor) {
  return Padding(
    padding: const EdgeInsets.all(4.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontFamily: 'Serif',
          ),
        ),
        Text(
          content,
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 16,
            color: textColor,
          ),
        ),
      ],
    ),
  );
}

Color statusColor(String status) {
  if (status.toLowerCase() == 'pending') {
    return Colors.orange.withOpacity(0.6);
  } else if (status.toLowerCase() == 'completed') {
    return Colors.green.withOpacity(0.6);
  } else if (status.toLowerCase() == 'cancelled') {
    return Colors.white.withOpacity(0.6);
  } else {
    return Colors.grey.withOpacity(0.6);
  }
}
