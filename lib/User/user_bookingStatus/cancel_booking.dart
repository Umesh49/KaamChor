import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CancellationData {
  final String bookingId;
  final String dateTime;
  final String serviceName;
  final String serviceProviderId;
  final String serviceProviderName;
  final String serviceProviderEmail;
  final String serviceProviderPhone;
  final String price;
  final String cancellationReason;
  final String refundAmount;

  CancellationData({
    required this.bookingId,
    required this.dateTime,
    required this.serviceName,
    required this.serviceProviderId,
    required this.serviceProviderName,
    required this.serviceProviderEmail,
    required this.serviceProviderPhone,
    required this.price,
    required this.cancellationReason,
    required this.refundAmount,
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

class UserStatusCancel extends StatelessWidget {
  const UserStatusCancel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cancellationData = CancellationData(
      bookingId: '#25678',
      dateTime: '2023-09-20 23:23:00',
      serviceName: 'Smart Device Maintenance',
      serviceProviderId: '12345',
      serviceProviderName: 'Umesh Yadav',
      price: '1000',
      cancellationReason: 'Service not needed anymore',
      refundAmount: '1000',
      serviceProviderEmail: 'umesh@gmail.com',
      serviceProviderPhone: '123456789',
    );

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
        title: const Text(
          'Cancelled',
          style: TextStyle(
            fontFamily: 'Serif',
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.teal,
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
                    cancellationData.bookingId,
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
                          cancellationData.serviceName,
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          'Date: ${_extractDate(cancellationData.dateTime)}',
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Time: ${_extractTime(cancellationData.dateTime)}',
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
                'About Service Provider',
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
                              'Provider Name:',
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
                              cancellationData.serviceProviderName,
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
                              cancellationData.serviceProviderEmail,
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
                              cancellationData.serviceProviderPhone,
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
                    buildRow("Price", "\u20B9 ${cancellationData.price}"),
                    const Divider(height: 2, thickness: 2),
                    buildRow("Discount", "\u20B9 100"),
                    const Divider(height: 2, thickness: 2),
                    buildRow("Sub Total",
                        "\u20B9 ${int.parse(cancellationData.price) - 100}"),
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
                                    fontFamily: 'Serif', fontSize: 16),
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
                        '\u20B9 ${int.parse(cancellationData.price) + 180}'),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Refund initiated:',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 16,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10.0),
                child: Text(
                  'If you have paid any amount it will be returned to you in 5-7 working days.',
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
