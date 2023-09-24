import 'package:flutter/material.dart';

import '../../constant/appbar.dart';
import '../../constant/body.dart';
import '../../constant/color.dart';
import '../../rating.dart';

class ServiceDetailsPage extends StatelessWidget {
  const ServiceDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        centerTitle: true,
        title: Text(
          'Air Condition',
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: Colors.teal,
              height: 300,
              child: Image.asset(
                'assets/vector/repair.gif',
                fit: BoxFit.fitWidth,
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildServiceInfo(),
                      const Divider(),
                      _buildDurationAndRating(),
                      const SizedBox(height: 16),
                      _buildDescription(),
                      const SizedBox(height: 16),
                      _buildProviderInfo(),
                      const SizedBox(height: 16),
                      _buildReviews(),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildBookNowButton(context),
    );
  }

  Widget _buildServiceInfo() {
    return const Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'AC Repair',
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                Icon(
                  rupee,
                  size: 25,
                  color: Colors.teal,
                ),
                Text(
                  '29878',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDurationAndRating() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.schedule,
                size: 16,
                color: Colors.teal,
              ),
              SizedBox(width: 8),
              Text(
                'Duration: 00:30 hours',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.star,
                size: 16,
                color: Colors.teal,
              ),
              SizedBox(width: 8),
              Text(
                '4.5 (123 reviews)',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description:',
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
            'Praesent euismod, elit non commodo gravida, elit nisi hendrerit justo, '
            'quis commodo nunc enim vel turpis.',
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProviderInfo() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About Provider:',
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        ProviderInfoCard(
          name: 'Mona Lisa',
          rating: '4.5',
          reviews: '123',
          imagePath: 'assets/avatar.jpg',
        ),
      ],
    );
  }

  Widget _buildReviews() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Reviews:',
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Column(
          children: [
            ReviewCard(
              reviewerName: 'Bhola',
              rating: '5',
              reviewText: 'Great service!',
            ),
            ReviewCard(
              reviewerName: 'Shambhu',
              rating: '4',
              reviewText: 'Good work.',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBookNowButton(BuildContext context) {
    return Container(
      width: double.infinity,
      alignment: Alignment.bottomCenter,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, '/schedulePage');
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
        ),
        child: Container(
          height: 70,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.black12, Colors.teal],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: const Text(
            'Book Now',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'serif',
              fontSize: 20.0,
            ),
          ),
        ),
      ),
    );
  }
}

class ProviderInfoCard extends StatelessWidget {
  final String name;
  final String rating;
  final String reviews;
  final String imagePath;

  const ProviderInfoCard({
    Key? key,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(imagePath),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rating: $rating',
                    style: const TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'Reviews: $reviews',
                    style: const TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ReviewCard extends StatelessWidget {
  final String reviewerName;
  final String rating;
  final String reviewText;

  const ReviewCard({
    Key? key,
    required this.reviewerName,
    required this.rating,
    required this.reviewText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Rating: ',
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  RatingGenerator(
                    rating: double.parse(rating),
                    size: 24,
                    star: Colors.amber,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Reviewer: $reviewerName',
                style: const TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                child: Text(
                  reviewText,
                  style: const TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
