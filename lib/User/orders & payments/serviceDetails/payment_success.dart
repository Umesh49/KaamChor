import 'package:flutter/material.dart';

import '../../../constant/appbar.dart';
import '../../navigation_bar/user_navBar.dart';

class PaymentSuccessScreen extends StatefulWidget {
  final String uuid;
  final String paymentId;

  const PaymentSuccessScreen({
    super.key,
    required this.uuid,
    required this.paymentId,
  });

  @override
  _PaymentSuccessScreenState createState() => _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState extends State<PaymentSuccessScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      showSnackBarAndRedirect();
    });
  }

  void showSnackBarAndRedirect() {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    scaffoldMessenger.showSnackBar(
      const SnackBar(
        content: Text('Redirecting to homepage...'),
        duration: Duration(seconds: 3),
      ),
    );

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.popUntil(context, (route) => route.isFirst);

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => UserNavBar(
            uuid: widget.uuid,
            userType: 'serviceSeeker',
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        title: Text(
          "Payment Successful",
          style: appBarTextStyle,
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 175,
            ),
            const Text(
              "Payment was successful.",
              style: TextStyle(
                fontSize: 28,
                color: Colors.green,
                fontFamily: 'Serif',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Payment ID: ${widget.paymentId}",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontFamily: 'Serif',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
