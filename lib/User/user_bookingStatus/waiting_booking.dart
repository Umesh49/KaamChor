import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class WaitingData {
  final String bookingId;
  final String dateTime;
  final String serviceName;
  final String serviceProviderId;
  final String serviceProviderName;
  final String serviceProviderEmail;
  final String serviceProviderPhone;
  final String price;

  WaitingData({
    required this.bookingId,
    required this.dateTime,
    required this.serviceName,
    required this.serviceProviderId,
    required this.serviceProviderName,
    required this.serviceProviderEmail,
    required this.serviceProviderPhone,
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

class UserStatusWait extends StatelessWidget {
  const UserStatusWait({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pendingData = WaitingData(
      bookingId: '#25678',
      dateTime: '2023-09-20 23:23:00',
      serviceName: 'Smart Device Maintenance',
      serviceProviderId: '12345',
      serviceProviderName: 'Umesh Yadav',
      serviceProviderEmail: 'umesh@example.com',
      serviceProviderPhone: '+1234567890',
      price: '1000',
    );

    Future<void> _callProvider() async {
      final Uri launchUri = Uri(
        scheme: 'tel',
        path: pendingData.serviceProviderPhone,
      );
      await launchUrl(launchUri);
    }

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
          'Pending',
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
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'About Service Provider',
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                          fontSize: 18,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.teal[800],
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                          onPressed: () {
                            _callProvider();
                          },
                          child: const Text(
                            "Call",
                            style: TextStyle(
                              fontFamily: 'Serif',
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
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
                                      pendingData.serviceProviderName,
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
                                      pendingData.serviceProviderEmail,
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
                                      pendingData.serviceProviderPhone,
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
                    twoText("Price", "\u20B9 ${pendingData.price}"),
                    const Divider(height: 2, thickness: 2),
                    twoText("Discount", "\u20B9 100"),
                    const Divider(height: 2, thickness: 2),
                    twoText("Sub Total",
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
                    twoText("Total Amount",
                        '\u20B9 ${int.parse(pendingData.price) + 180}'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget twoText(String title, String content) {
  return Padding(
    padding: const EdgeInsets.all(4.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
          ),
        ),
        Text(
          content,
          style: const TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
          ),
        ),
      ],
    ),
  );
}
