import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CouponPage extends StatelessWidget {
  const CouponPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Coupons & Offers',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          PromotionCard(
            title: '20% Off Screen Repair',
            description: 'Get 20% off on repairs. Limited time offer!',
            couponCode: 'SCREEN20',
            image: 'assets/images/coup/promo.jpg',
          ),
          PromotionCard(
            title: 'Free Diagnostic',
            description: 'Get a free diagnostic for your device.',
            couponCode: 'FREE_DIAG',
            image: 'assets/images/coup/promo1.jpg',
          ),
          PromotionCard(
            title: 'First repair free',
            description: 'Get a free repair for your first service.',
            couponCode: 'FIRSTFREE',
            image: 'assets/images/coup/promo2.png',
          ),
          PromotionCard(
            title: 'Buy 2 Get 1 free',
            description: 'Do two repairs and get one free.',
            couponCode: 'B2G1FREE',
            image: 'assets/images/coup/promo3.png',
          ),
          PromotionCard(
            title: '50% discount on Car Service',
            description: 'Get discount for your car servicing.',
            couponCode: 'CAR50OFF',
            image: 'assets/images/coup/promo4.png',
          ),
          PromotionCard(
            title: '25% off for Independence Day',
            description: 'Celebrate Independence Day with KaamChor',
            couponCode: 'IDAY25OFF',
            image: 'assets/images/coup/promo5.png',
          ),
          PromotionCard(
            title: '6 months subscription',
            description:
                'Buy a subscription and get 10% cashback on each service.',
            couponCode: 'SUBS10CB',
            image: 'assets/images/coup/promo6.png',
          ),
        ],
      ),
    );
  }
}

class PromotionCard extends StatelessWidget {
  final String title;
  final String description;
  final String couponCode;
  final String image;

  const PromotionCard({
    Key? key,
    required this.title,
    required this.description,
    required this.couponCode,
    required this.image,
  }) : super(key: key);

  void copyCouponCode(BuildContext context) {
    Clipboard.setData(ClipboardData(text: couponCode));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Coupon code copied: $couponCode'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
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
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Coupon Code:',
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            couponCode,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () => copyCouponCode(context),
                        child: const Text(
                          'Copy',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.blue,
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
    );
  }
}
