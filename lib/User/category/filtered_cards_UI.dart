import 'dart:math';

import 'package:flutter/material.dart';
import 'package:kaamchor/User/user_bookingStatus/serviceDetailsPage.dart';

import '../../constant/color.dart';
import '../../model/ServiceModel.dart';
import '../../rating.dart';

class FilteredListCards extends StatelessWidget {
  final ServiceModel service;
  final int? filterCommonServiceId;

  const FilteredListCards({
    Key? key,
    required this.service,
    this.filterCommonServiceId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (filterCommonServiceId != null &&
        service.commonServiceId != filterCommonServiceId) {
      return Container();
    }

    final reviewCount = generateRandomReviewCount();

    return GestureDetector(
      onTap: () => navigateToServiceDetails(context),
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  child: AspectRatio(
                    aspectRatio: 16 / 12,
                    child: Image.network(
                      service.imageUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      service.commonServiceName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: 'Serif',
                      ),
                    ),
                  ),
                ),
              ],
            ),
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.teal, appBarColor],
                  ),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              service.serviceName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Serif',
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Text(
                            "Based on $reviewCount reviews",
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Serif',
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Divider(
                        color: Colors.white,
                        height: 4,
                      ),
                      Row(
                        children: [
                          const Text(
                            "Ratings: ",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Serif',
                              color: Colors.white,
                            ),
                          ),
                          RatingGenerator(
                            rating: service.rating.toDouble(),
                            star: Colors.amberAccent,
                            size: 24,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void navigateToServiceDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ServiceDetailsPage(service: service),
      ),
    );
  }

  int generateRandomReviewCount() {
    return Random().nextInt(100);
  }
}
