import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constant/appbar.dart';
import '../constant/color.dart';

class CouponPage extends StatefulWidget {
  const CouponPage({super.key});

  @override
  State<CouponPage> createState() => _CouponPageState();
}

class _CouponPageState extends State<CouponPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          'Coupons & Offers',
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          PromotionCard(
            title: '15% off on digital payment',
            couponCode: 'DIGITALSAVE',
            image: 'assets/coupons/DigitalSave.png',
          ),
          PromotionCard(
            title: '100 Rs off on your first Repair',
            couponCode: 'FIRSTREPAIR',
            image: 'assets/coupons/FirstRepair.png',
          ),
          PromotionCard(
            title: 'First repair is free',
            couponCode: 'FIRSTFREE',
            image: 'assets/coupons/FirstTime.png',
          ),
          PromotionCard(
            title: 'Refer app to friend and get 20% off',
            couponCode: 'REFER20',
            image: 'assets/coupons/Refer20.png',
          ),
          PromotionCard(
            title: '10% off on any repair service',
            couponCode: 'REPAIR10',
            image: 'assets/coupons/Repair10.png',
          ),
          PromotionCard(
            title: '20% off instantly on any repair',
            couponCode: 'SAVE20NOW',
            image: 'assets/coupons/Save20Now.png',
          ),
        ],
      ),
    );
  }
}

class PromotionCard extends StatelessWidget {
  final String title;
  final String couponCode;
  final String image;

  const PromotionCard({
    Key? key,
    required this.title,
    required this.couponCode,
    required this.image,
  }) : super(key: key);

  void copyCouponCode(BuildContext context) {
    Clipboard.setData(ClipboardData(text: couponCode));
    showAwesomeSnackbar(context, 'Coupon code $couponCode has been copied!');
  }

  void showAwesomeSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        content: AwesomeSnackbarContent(
          title: 'Coupon Copied!',
          message: message,
          contentType: ContentType.warning,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Colors.white,
                appBarColor,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(10)),
                child: Image.asset(
                  image,
                  fit: BoxFit.fitWidth,
                  width: double.infinity,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'serif',
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Coupon Code: ',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'serif',
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              couponCode,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'serif',
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () => copyCouponCode(context),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.teal,
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Copy',
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'serif',
                            ),
                          ),
                        ),
                      ],
                    ),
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
