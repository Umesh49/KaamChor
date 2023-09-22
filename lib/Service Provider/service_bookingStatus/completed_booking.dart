import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class CompletedData {
  final String bookingId;
  final String dateTime;
  final String serviceName;
  final String customerId;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String price;

  CompletedData({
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

class StatusCompleted extends StatelessWidget {
  const StatusCompleted({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final completionData = CompletedData(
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
          'Completed',
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
        actions: <Widget>[
          TextButton(
            onPressed: () {},
            child: const Text(
              'Check Status',
              style: TextStyle(
                fontFamily: 'Serif',
                color: Colors.white,
              ),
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
                    completionData.bookingId,
                    style: const TextStyle(
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const Divider(),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          completionData.serviceName,
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          'Date: ${_extractDate(completionData.dateTime)}',
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Time: ${_extractTime(completionData.dateTime)}',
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
              const Divider(),
              const Text(
                'About Customer',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                  fontSize: 18,
                ),
              ),
              Row(
                children: <Widget>[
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
                              completionData.customerName,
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
                              completionData.customerEmail,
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
                              completionData.customerPhone,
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
              const Divider(),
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
                    buildRow("Price", "\u20B9 ${completionData.price}"),
                    const Divider(height: 2, thickness: 2),
                    buildRow("Discount", "\u20B9 100"),
                    const Divider(height: 2, thickness: 2),
                    buildRow("Sub Total",
                        "\u20B9 ${int.parse(completionData.price) - 100}"),
                    const Divider(height: 2, thickness: 2),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                "GST",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Serif',
                                ),
                              ),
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
                        '\u20B9 ${int.parse(completionData.price) + 180}'),
                  ],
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
