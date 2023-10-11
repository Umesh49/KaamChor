import 'package:flutter/material.dart';
import 'package:kaamchor/User/orders%20&%20payments/razorPayment.dart';

import '../../constant/appbar.dart';
import '../../constant/color.dart';
import '../../model/ServicePaymentData.dart';
import '../profile_account/coupon_and_offers/promo logic/promo_logic.dart';

class CheckoutPage extends StatefulWidget {
  final ServicePaymentData servicePaymentData;
  final String uuid;

  const CheckoutPage({
    Key? key,
    required this.servicePaymentData,
    required this.uuid,
  }) : super(key: key);

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  double appliedPromoValue = 0.0;

  @override
  Widget build(BuildContext context) {
    double normalPrice =
        double.tryParse(widget.servicePaymentData.service.price) ?? 0.0;
    double couponPrice = normalPrice * appliedPromoValue;
    double tax = normalPrice * 0.15;
    double visitingCharge = 100.0;
    double subtotal = normalPrice - couponPrice + tax;
    double onlineServiceTax = 0.05 * normalPrice;
    double total = subtotal + visitingCharge + onlineServiceTax;
    total = double.parse(total.toStringAsFixed(2));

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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _buildScheduleInfo(),
            const SizedBox(height: 16),
            _buildAddressInfo(),
            const SizedBox(height: 16),
            PromoLogic(
              servicePaymentData: widget.servicePaymentData,
              onApplyPromo: (double promoValue) {
                setState(() {
                  appliedPromoValue = promoValue;
                });
              },
            ),
            _buildRepairCosts(
              "Normal Price",
              "\u20B9 $normalPrice",
              "Coupon",
              "- \u20B9 $couponPrice",
              "Tax",
              "+ \u20B9 $tax",
              "Subtotal",
              "\u20B9 $subtotal",
              "Visiting Charge",
              "+ \u20B9 $visitingCharge",
              "Online Service Tax",
              "+ \u20B9 $onlineServiceTax",
              "Total Amount",
              "\u20B9 $total",
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomPayment(context, total),
    );
  }

  Widget _buildScheduleInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Schedule Date & Time:",
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ListTile(
          title: const Text(
            "Date",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 18,
            ),
          ),
          subtitle: Text(
            "${widget.servicePaymentData.selectedDate}, "
            "${widget.servicePaymentData.selectedMonth} "
            "${widget.servicePaymentData.selectedYear}",
            style: const TextStyle(
              fontFamily: 'Serif',
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ),
        ListTile(
          title: const Text(
            "Time",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 18,
            ),
          ),
          subtitle: Text(
            widget.servicePaymentData.selectedTimeSlot,
            style: const TextStyle(
              fontFamily: 'Serif',
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddressInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Address",
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.servicePaymentData.selectedAddress,
            style: const TextStyle(
              fontFamily: 'Serif',
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRepairCosts(
    String title1,
    String cost1,
    String title2,
    String cost2,
    String title3,
    String cost3,
    String title4,
    String cost4,
    String title5,
    String cost5,
    String title6,
    String cost6,
    String title7,
    String cost7,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Price Details",
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildPriceItem(title1, cost1),
        _buildPriceItem(title2, cost2),
        _buildPriceItem(title3, cost3),
        _buildPriceItem(title4, cost4),
        _buildPriceItem(title5, cost5),
        _buildPriceItem(title6, cost6),
        _buildPriceItem(title7, cost7),
      ],
    );
  }

  Widget _buildPriceItem(String title, String cost) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 18,
              color: getTitleColor(title),
            ),
          ),
          Text(
            cost,
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 18,
              color: getCostColor(cost),
            ),
          ),
        ],
      ),
    );
  }

  Color getTitleColor(String title) {
    if (title.contains("Coupon")) {
      return Colors.green;
    }
    return Colors.black;
  }

  Color getCostColor(String cost) {
    if (cost.contains("+")) {
      return Colors.green;
    } else if (cost.contains("-")) {
      return Colors.red;
    }
    return Colors.black;
  }

  Widget _buildBottomPayment(BuildContext context, double total) {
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
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '\u20B9  $total',
                style: const TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Padding(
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
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PaymentScreen(
                    servicePaymentData: widget.servicePaymentData,
                    uuid: widget.uuid,
                    totalAmount: total,
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              elevation: 0,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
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
