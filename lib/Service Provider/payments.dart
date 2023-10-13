import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kaamchor/constant/appbar.dart';

import '../api/mainUrl.dart';
import '../constant/color.dart';
import '../model/PaymentData.dart';

class Payments extends StatefulWidget {
  final String userUuid;
  final String userType;

  Payments({
    Key? key,
    required this.userUuid,
    required this.userType,
  });

  @override
  State<Payments> createState() => _PaymentsState();
}

class _PaymentsState extends State<Payments> {
  Future<List<PaymentData>> fetchPaymentData(String userUuid) async {
    final response = await http.get(Uri.parse('$apiUrl/payment/$userUuid/'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      print('Received data from API: $data');
      final paymentDataList =
          data.map((item) => PaymentData.fromJson(item)).toList();
      return paymentDataList;
    } else {
      print('Failed to fetch booking data: ${response.statusCode}');
      throw Exception('Failed to fetch booking data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        title: Text(
          "Payments",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: FutureBuilder<List<PaymentData>>(
        future: fetchPaymentData(widget.userUuid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No payment data found.'));
          } else {
            final paymentDataList = snapshot.data!;
            return ListView.builder(
              itemCount: paymentDataList.length,
              itemBuilder: (context, index) {
                final paymentData = paymentDataList[index];
                return PaymentCard(paymentData);
              },
            );
          }
        },
      ),
    );
  }
}

class PaymentCard extends StatelessWidget {
  final PaymentData paymentData;

  PaymentCard(this.paymentData);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(),
        ),
        child: Column(
          children: [
            CustomerData(
                paymentData.serviceName, paymentData.orderID.toString()),
            const Divider(
              height: 2,
              color: Colors.black,
            ),
            buildRow("Payment ID", paymentData.paymentId),
            horizontalDivider(),
            buildRow("Payment Status", paymentData.status),
            horizontalDivider(),
            buildRow(
              "Amount",
              "\u20B9 ${paymentData.amount}",
            ),
          ],
        ),
      ),
    );
  }
}

Widget horizontalDivider() {
  return const Padding(
    padding: EdgeInsets.symmetric(horizontal: 15),
    child: Divider(height: 2, thickness: 2),
  );
}

Widget buildRow(String title, String content) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontFamily: 'Serif', fontSize: 18, color: Colors.black54),
        ),
        Text(
          content,
          style: const TextStyle(
              fontFamily: 'Serif', fontSize: 18, color: Colors.black54),
        ),
      ],
    ),
  );
}

Widget CustomerData(String name, String orderID) {
  return Container(
    decoration: const BoxDecoration(
      color: Colors.tealAccent,
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(10),
        topLeft: Radius.circular(10),
      ),
    ),
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          name,
          style: const TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'Order ID: $orderID',
          style: const TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
      ],
    ),
  );
}
