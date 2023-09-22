import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class PendingData {
  final String bookingId;
  final String dateTime;
  final String serviceName;
  final String customerId;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String price;

  PendingData({
    required this.bookingId,
    required this.dateTime,
    required this.serviceName,
    required this.customerId,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.price,
  });
}

String _extractDate(String dateTimeString) {
  final dateTime = DateTime.parse(dateTimeString);
  final formattedDate = DateFormat.yMMMd().format(dateTime);
  return formattedDate;
}

String _extractTime(String dateTimeString) {
  final dateTime = DateTime.parse(dateTimeString);
  final formattedTime = DateFormat.jm().format(dateTime);
  return formattedTime;
}

class StatusPending extends StatelessWidget {
  const StatusPending({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pendingData = PendingData(
      bookingId: '#25678',
      dateTime: '2023-09-20 23:23:00',
      serviceName: 'Smart Device Maintenance',
      customerId: '12345',
      customerName: 'Umesh Yadav',
      customerEmail: 'umesh@example.com',
      customerPhone: '+1234567890',
      price: '1000',
    );

    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          'Pending',
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
        actions: <Widget>[
          TextButton(
            onPressed: () {},
            child: const Text(
              'Check Status',
              style: TextStyle(fontFamily: 'Serif', color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const Text(
                    'Booking ID:',
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    pendingData.bookingId,
                    style: const TextStyle(
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const Divider(height: 2, thickness: 2),
              const SizedBox(height: 10.0),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pendingData.serviceName,
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          'Date: ${_extractDate(pendingData.dateTime)}',
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Time: ${_extractTime(pendingData.dateTime)}',
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.teal,
                      ),
                      child: const Icon(
                        Icons.image,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 2, thickness: 2),
              const SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'About Customer',
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                      fontSize: 18,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.teal,
                    ),
                    child: const Text('Get Directions'),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Row(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/logo/KaamChor.png'),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: [
                                const Text(
                                  'Customer Name:',
                                  style: TextStyle(
                                    fontFamily: 'Serif',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  pendingData.customerName,
                                  style: const TextStyle(
                                    fontFamily: 'Serif',
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8.0),
                            Row(
                              children: [
                                const Icon(Icons.mail),
                                const SizedBox(width: 8.0),
                                Text(
                                  pendingData.customerEmail,
                                  style: const TextStyle(
                                    fontFamily: 'Serif',
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8.0),
                            Row(
                              children: [
                                const Icon(Icons.phone),
                                const SizedBox(width: 8.0),
                                Text(
                                  pendingData.customerPhone,
                                  style: const TextStyle(
                                    fontFamily: 'Serif',
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: 10.0),
              const Text(
                'Price Detail',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                  fontSize: 18,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.tealAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    buildRow("Price", "\u20B9 ${pendingData.price}"),
                    const Divider(height: 2, thickness: 2),
                    buildRow("Discount", "\u20B9 100"),
                    const Divider(height: 2, thickness: 2),
                    buildRow("Sub Total",
                        "\u20B9 ${int.parse(pendingData.price) - 100}"),
                    const Divider(height: 2, thickness: 2),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text("GST",
                                  style: TextStyle(
                                      fontFamily: 'Serif', fontSize: 16)),
                              SizedBox(width: 2),
                              Tooltip(
                                message: 'Service Charge: 18%',
                                child: Icon(
                                  Icons.info,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '\u20B9 180',
                            style: TextStyle(
                              fontFamily: 'Serif',
                              fontSize: 16,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(
                      height: 2,
                      thickness: 4,
                      color: Colors.black,
                    ),
                    buildRow("Total Amount",
                        '\u20B9 ${int.parse(pendingData.price) + 180}'),
                  ],
                ),
              ),
              const Divider(),
              const SizedBox(height: 10.0),
              const Text(
                'Payment Status',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                  fontSize: 18,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 4),
                child: Text(
                  'Payment is done in advance by the customer.',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildRow(String title, String content) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Serif',
              fontSize: 16,
            ),
          ),
          Text(
            content,
            style: const TextStyle(
              fontFamily: 'Serif',
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
