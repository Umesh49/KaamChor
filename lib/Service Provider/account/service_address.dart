import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import '../../constant/body.dart';

class ServiceAddress extends StatelessWidget {
  const ServiceAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          'Service Address',
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          _buildServiceCard(
            '123 Bandra Street',
            '9:00 AM - 5:00 PM',
            'Scheduled',
          ),
          _buildServiceCard(
            '456 Khar Road',
            '1:00 PM - 3:00 PM',
            'In Progress',
          ),
          _buildServiceCard(
            'Gandhi Market',
            '10:30 AM - 11:30 AM',
            'Completed',
          ),
          _buildServiceCard(
            '1234 Koliwada ',
            '12:00 AM - 5:00 PM',
            'Cancelled',
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(String address, String time, String status) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: const BoxDecoration(
                color: addressBoxColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              padding: const EdgeInsets.all(12.0),
              child: Text(
                'Address: $address',
                style: addressTextStyle,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Time: $time',
                    style: timeTextStyle,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(status),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(status, style: statusTextStyle),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Cancelled':
        return Colors.red;
      case 'Scheduled':
        return Colors.teal;
      case 'In Progress':
        return Colors.orange;
      case 'Completed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
