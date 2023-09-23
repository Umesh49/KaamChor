import 'package:flutter/material.dart';
import 'package:kaamchor/User/payment.dart';

import '../constant/appbar.dart';
import '../constant/color.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({Key? key}) : super(key: key);

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

TotalPayment payment = TotalPayment(
  amount: 282,
);

RazorPayment razorPayment = RazorPayment();

class _CheckoutPageState extends State<CheckoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        title: Text(
          "Checkout",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        leading: buildBackButton(context),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            _buildScheduleInfo(),
            const Divider(),
            _buildAddressInfo(),
            const SizedBox(height: 5),
            const Divider(),
            const PromoLogic(),
            const SizedBox(height: 4),
            const Divider(),
            _buildRepairCosts(),
            const Divider(),
            const SizedBox(height: 4),
            const ListTile(
              title: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "Additional Info",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                  ),
                ),
              ),
              subtitle: Padding(
                padding: EdgeInsets.all(5.0),
                child: TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Write here....',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 50,
            )
          ],
        ),
      ),
      bottomSheet: _buildBottomPayment(),
    );
  }

  Widget _buildScheduleInfo() {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Column(
        children: [
          Text(
            "Schedule Date & Time:",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              Expanded(
                child: ListTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Date",
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        "24",
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    "Mar 2023",
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Time",
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        "24:00",
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    "Mar 2023",
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddressInfo() {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Column(
        children: [
          Text(
            "Address",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Text(
                    "Sewree X Road, Badalaa West Mumbai 400022",
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRepairCosts() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          const Text(
            "Price Details",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Card(
            elevation: 4,
            child: Container(
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.all(8),
              child: Column(
                children: [
                  _buildRepairItem("Price", "\u20B9 100"),
                  const SizedBox(
                    height: 2,
                  ),
                  _buildRepairItem("Discount", "\u20B9 50"),
                  const SizedBox(
                    height: 2,
                  ),
                  _buildRepairItem("Coupon", "\u20B9 0"),
                  const SizedBox(
                    height: 2,
                  ),
                  _buildRepairItem("Subtotal", "\u20B9 1233"),
                  const SizedBox(
                    height: 2,
                  ),
                  _buildRepairItem("Tax", "\u20B9 300"),
                  const SizedBox(
                    height: 2,
                  ),
                  const Divider(
                    height: 2,
                    thickness: 2,
                  ),
                  _buildRepairItem("Total Amount", "\u20B9 300"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRepairItem(String title, String cost) {
    return Row(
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
          cost,
          style: const TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomPayment() {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.teal],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  '\u20B9 180',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 22,
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  'Total amount',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 17,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {
              razorPayment.openCheckout(context, payment);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              elevation: 0,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.tealAccent, Colors.black54],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Payment Gateway",
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PromoLogic extends StatefulWidget {
  const PromoLogic({Key? key}) : super(key: key);

  @override
  State<PromoLogic> createState() => _PromoLogicState();
}

class _PromoLogicState extends State<PromoLogic> {
  final TextEditingController _promoCodeController = TextEditingController();
  String appliedText = "";

  void _applyPromoCode() {
    String enteredText = _promoCodeController.text;
    if (enteredText.isNotEmpty) {
      setState(() {
        appliedText = enteredText;
        _promoCodeController.clear();
      });
    }
  }

  void _removeAppliedText() {
    setState(() {
      appliedText = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          const Text(
            "Promo Code",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (appliedText.isNotEmpty)
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: _removeAppliedText,
                  child: const Icon(
                    Icons.cancel,
                    color: Colors.red,
                  ),
                ),
                Text(
                  ' Promo code $appliedText has been successfully applied',
                  style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'Serif',
                    fontStyle: FontStyle.italic,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: TextFormField(
                    controller: _promoCodeController,
                    style: const TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(12.0),
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: _applyPromoCode,
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: Text(
                    "Apply",
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/couponCode');
                },
                child: const Text(
                  'Check Promos',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Colors.blue,
                    fontFamily: 'Serif',
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
