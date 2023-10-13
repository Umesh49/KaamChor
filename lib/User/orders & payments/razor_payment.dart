import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kaamchor/User/orders%20&%20payments/serviceDetails/payment_failure.dart';
import 'package:kaamchor/User/orders%20&%20payments/serviceDetails/payment_success.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../api/mainUrl.dart';
import '../../model/ServicePaymentData.dart';

class PaymentScreen {
  final BuildContext context;
  final ServicePaymentData servicePaymentData;
  final String uuid;
  final double totalAmount;

  PaymentScreen({
    required this.context,
    required this.uuid,
    required this.servicePaymentData,
    required this.totalAmount,
  });

  void processPayment() {
    final Razorpay _razorpay = Razorpay();
    final options = {
      'key': 'rzp_test_PaZObYgUzn4Dzw',
      'amount': (totalAmount * 100).toInt(),
      'name': 'KaamChor',
      'description': servicePaymentData.service.serviceName,
      'prefill': {'contact': '8691847468', 'email': 'kaamchor@gmail.com'},
      'external': {
        'wallets': ['paytm']
      }
    };
    try {
      _razorpay.open(options);

      _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
      _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  Future<void> sendPaymentData({
    required String status,
    required String orderId,
    String? paymentId,
  }) async {
    try {
      final requestPayload = {
        'uuid': uuid,
        'job_seeker_id': servicePaymentData.jobSeekerData.user_uuid,
        'amount': totalAmount,
        'address': servicePaymentData.selectedAddress,
        'time_slot': servicePaymentData.selectedTimeSlot,
        'status': status,
        'payment_id': paymentId,
        'service_id': servicePaymentData.service.serviceId,
      };

      print('Sending data to the server:');
      print(requestPayload);
      final response = await http.post(
        Uri.parse('$apiUrl/send_payment_data/'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestPayload),
      );

      print('Received response from the server:');
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        print('Payment data sent successfully');
        // Handle success as needed
      } else {
        print('Failed to send payment data: ${response.statusCode}');
        print('Error response: ${response.body}');
        // Handle the error appropriately
      }
    } catch (e) {
      print('Error sending payment data: $e');
      // Handle the error appropriately
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    final orderId = response.orderId ?? '';
    final paymentId = response.paymentId;
    if (paymentId != null) {
      print("Payment success: $paymentId");
      sendPaymentData(
        status: 'success',
        orderId: orderId,
        paymentId: paymentId,
      );

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => PaymentSuccessScreen(
            uuid: uuid,
            paymentId: paymentId,
          ),
        ),
      );
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment error: ${response.code} - ${response.message}");
    sendPaymentData(
      status: 'failed',
      orderId: 'failed',
      paymentId: 'Error',
    );

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => PaymentFailureScreen(
          uuid: uuid,
        ),
      ),
    );
  }
}
