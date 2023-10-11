import 'package:flutter/material.dart';
import 'package:kaamchor/User/profile_account/coupon_and_offers/main/coupon_offer_main.dart';
import 'package:kaamchor/model/ServicePaymentData.dart';

class PromoLogic extends StatefulWidget {
  final Function(double) onApplyPromo;

  const PromoLogic({
    Key? key,
    required this.onApplyPromo,
    required ServicePaymentData servicePaymentData,
  }) : super(key: key);

  @override
  State<PromoLogic> createState() => _PromoLogicState();
}

class _PromoLogicState extends State<PromoLogic> {
  final TextEditingController _promoCodeController = TextEditingController();
  String appliedText = "";
  Color appliedTextColor = Colors.teal;

  final Map<String, double> availableCouponCodes = {
    'DIGITALSAVE': 0.15,
    'FIRSTREPAIR': 0.10,
    'FIRST50': 0.50,
    'REFER20': 0.20,
    'REPAIR10': 0.10,
    'SAVE20NOW': 0.20,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Enter Promo Code",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
              fontFamily: 'Serif',
            ),
          ),
          const SizedBox(height: 16),
          if (appliedText.isNotEmpty)
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  appliedTextColor == Colors.teal ? Icons.done : Icons.cancel,
                  color: appliedTextColor,
                ),
                Text(
                  ' $appliedText',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'Serif',
                    fontStyle: FontStyle.italic,
                    color: appliedTextColor,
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
                      fontSize: 16,
                      fontFamily: 'Serif',
                      color: Colors.black,
                    ),
                    decoration: InputDecoration(
                      hintText: "Enter promo code",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Colors.teal),
                      ),
                      contentPadding: const EdgeInsets.all(12.0),
                    ),
                    textCapitalization: TextCapitalization.characters,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: _applyPromoCode,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  child: Text(
                    "Apply",
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Serif',
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _checkAvailableCoupons,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.blue,
                ),
                child: const Text(
                  "Check Available Coupons",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'Serif',
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _applyPromoCode() {
    String enteredText = _promoCodeController.text.toUpperCase();
    if (enteredText.isNotEmpty) {
      if (availableCouponCodes.containsKey(enteredText)) {
        double promoValue = availableCouponCodes[enteredText]!;
        widget.onApplyPromo(promoValue);

        setState(() {
          appliedText = "Coupon Code Applied: $enteredText";
          appliedTextColor = Colors.teal;
          _promoCodeController.clear();
        });
      } else {
        setState(() {
          appliedText = "Invalid Coupon Code";
          appliedTextColor = Colors.red;
        });
      }
    }
  }

  void _checkAvailableCoupons() {
    Navigator.push(context,
        MaterialPageRoute(builder: (context) => const CouponAndOffer()));
  }

  @override
  void dispose() {
    super.dispose();
    _promoCodeController.dispose();
  }
}
