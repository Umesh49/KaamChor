import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class TotalPayment {
  final int amount;

  TotalPayment({
    required this.amount,
  });
}

class RazorPayment {
  late Razorpay _razorpay;
  BuildContext? _context;

  RazorPayment() {
    _razorpay = Razorpay()
      ..on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess)
      ..on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError)
      ..on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void openCheckout(BuildContext context, TotalPayment payment) async {
    _context = context;

    final options = {
      'key': 'rzp_test_XJsAmeB6OcbAVc',
      'amount': payment.amount,
      'name': 'KaamChor',
      'description': 'Repair Ka Paisa',
      'timeout': 60,
      'prefill': {'contact': '8691847468', 'email': 'umesh24703@gmail.com'},
      'external': {
        'wallets': ['paytm']
      }
    };

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    try {
      _razorpay.open(options);
    } catch (e) {
      _showErrorDialog("Error: ${e.toString()}");
    }
  }

  void _showToast(String message) {
    Fluttertoast.showToast(msg: message);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    final paymentId = response.paymentId ?? "Unknown Payment ID";
    _showToast("SUCCESS: $paymentId");
    Navigator.of(_context!).pop();
    _redirectToPaymentStatusPage(true);
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    final code = response.code.toString();
    final message = response.message ?? "Unknown Error Message";
    _showToast("ERROR: $code - $message");

    Navigator.of(_context!).pop();
    _redirectToPaymentStatusPage(false);
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    final walletName = response.walletName ?? "Unknown Wallet";
    _showToast("EXTERNAL_WALLET: $walletName");
  }

  void dispose() {
    _razorpay.clear();
  }

  void _showErrorDialog(String message) {
    Navigator.of(_context!).pop();
    showDialog(
      context: _context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            "Error",
            style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
          ),
          content: Text(
            message,
            style: const TextStyle(fontSize: 16.0),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text(
                "OK",
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.blue,
                ),
              ),
              onPressed: () {
                Navigator.of(_context!).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _redirectToPaymentStatusPage(bool isSuccess) {
    Navigator.of(_context!).push(
      MaterialPageRoute(
        builder: (context) => Receipt(isSuccess: isSuccess),
      ),
    );
  }
}

class Receipt extends StatefulWidget {
  final bool isSuccess;

  const Receipt({super.key, required this.isSuccess});

  @override
  State<Receipt> createState() => _ReceiptState();
}

class _ReceiptState extends State<Receipt> {
  @override
  void initState() {
    super.initState();
    if (widget.isSuccess) {
      _showToast("Redirecting to Homepage");
      Future.delayed(const Duration(seconds: 4), () {
        Navigator.of(context).pushReplacementNamed('/userNavBar');
      });
    }
  }

  void _showToast(String message) {
    Fluttertoast.showToast(msg: message);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: const Text(
          "Payment Status",
          style:
              TextStyle(fontSize: 24, fontFamily: "serif", color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              _buildStatusIcon(),
              const SizedBox(height: 20),
              _buildStatusText(),
              const SizedBox(height: 10),
              _buildStatusDescription(),
              const SizedBox(height: 30),
              if (!widget.isSuccess) ...[
                _buildTryAgainButton(),
                _buildReturnToHomeButton(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIcon() {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: widget.isSuccess ? Colors.green : Colors.red,
      ),
      child: Center(
        child: Icon(
          widget.isSuccess ? Icons.check : Icons.cancel,
          color: Colors.white,
          size: 80,
        ),
      ),
    );
  }

  Widget _buildStatusText() {
    return Text(
      widget.isSuccess ? "Thank You!" : "Oops!",
      style: const TextStyle(
        fontFamily: "serif",
        fontSize: 34,
        fontWeight: FontWeight.bold,
        color: Colors.teal,
      ),
    );
  }

  Widget _buildStatusDescription() {
    return Text(
      widget.isSuccess
          ? "Your booking is confirmed."
          : "Looks like you encountered some error.\n Payment was unsuccessful.",
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontFamily: "serif",
        fontSize: 24,
        color: Colors.black,
      ),
    );
  }

  Widget _buildTryAgainButton() {
    return ElevatedButton(
      onPressed: () {
        Navigator.of(context).pushReplacementNamed('/checkOutPage');
      },
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal, // Text color
      ),
      child: const Text(
        "Try Again",
        style: TextStyle(
          fontFamily: "serif",
          fontSize: 18,
        ),
      ),
    );
  }

  Widget _buildReturnToHomeButton() {
    return ElevatedButton(
      onPressed: () {
        Navigator.of(context).pushReplacementNamed('/userNavBar');
      },
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal, // Text color
      ),
      child: const Text(
        "Return to Home",
        style: TextStyle(
          fontFamily: "serif",
          fontSize: 18,
        ),
      ),
    );
  }
}
