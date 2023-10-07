import 'package:flutter/material.dart';

import '../../../model/ServiceModel.dart';
import '../../orders & payments/serviceDetails/service_details_page.dart';

class ServiceCard extends StatelessWidget {
  final ServiceModel service;
  final String uuid;

  const ServiceCard({
    super.key,
    required this.service,
    required this.uuid,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ServiceDetailsPage(
              service: service,
              uuid: uuid,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 12,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  service.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              service.serviceName,
              style: const TextStyle(
                fontSize: 18,
                fontFamily: 'Serif',
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                Text(
                  "Based on ${service.reviewCount} reviews",
                  style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'Serif',
                    color: Colors.grey,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),
                    Text(
                      '${service.ratingCount}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: 'Serif',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Text(
              '₹ ${service.price}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontFamily: 'Serif',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
