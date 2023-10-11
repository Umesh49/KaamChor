import 'package:flutter/material.dart';

import '../../../../constant/appbar.dart';
import '../../../../constant/color.dart';
import '../coupon_list.dart';

class CouponAndOffer extends StatelessWidget {
  const CouponAndOffer({Key? key}) : super(key: key);

  void _showCouponSnackBar(BuildContext context, String couponCode) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Coupon code selected: $couponCode'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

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
      body: CouponList(
        onCouponSelected: (couponCode) {
          _showCouponSnackBar(context, couponCode);
        },
      ),
    );
  }
}
