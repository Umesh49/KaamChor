import 'package:flutter/material.dart';

import '../../../../constant/appbar.dart';
import '../../../../constant/color.dart';
import '../coupon_list.dart';

class CouponAndOffer extends StatelessWidget {
  const CouponAndOffer({Key? key}) : super(key: key);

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
      body: const CouponList(),
    );
  }
}
