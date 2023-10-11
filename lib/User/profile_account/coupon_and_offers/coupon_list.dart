import 'package:flutter/material.dart';

import 'coupon_card_UI.dart';

class CouponList extends StatelessWidget {
  const CouponList(
      {Key? key, required Null Function(dynamic couponCode) onCouponSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      children: const [
        CouponCardUi(
          title: '15% off on digital payment',
          couponCode: 'DIGITALSAVE',
          image: 'assets/coupons/DigitalSave.png',
        ),
        CouponCardUi(
          title: '100 Rs off on your first Repair',
          couponCode: 'FIRSTREPAIR',
          image: 'assets/coupons/FirstRepair.png',
        ),
        CouponCardUi(
          title: 'First repair gets 50% off',
          couponCode: 'FIRST50',
          image: 'assets/coupons/FirstTime.png',
        ),
        CouponCardUi(
          title: 'Refer app to friend and get 20% off',
          couponCode: 'REFER20',
          image: 'assets/coupons/Refer20.png',
        ),
        CouponCardUi(
          title: '10% off on any repair service',
          couponCode: 'REPAIR10',
          image: 'assets/coupons/Repair10.png',
        ),
        CouponCardUi(
          title: '20% off instantly on any repair',
          couponCode: 'SAVE20NOW',
          image: 'assets/coupons/Save20Now.png',
        ),
      ],
    );
  }
}
