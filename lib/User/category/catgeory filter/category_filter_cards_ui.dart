import 'package:flutter/material.dart';

import '../../../constant/color.dart';
import '../../../model/ServiceModel.dart';
import '../../../rating.dart';
import '../../orders & payments/serviceDetails/service_details_page.dart';

class CategoryFilterCardUi extends StatefulWidget {
  final ServiceModel service;
  final int? filterCommonServiceId;
  final String uuid;

  const CategoryFilterCardUi({
    Key? key,
    required this.service,
    this.filterCommonServiceId,
    required this.uuid,
  }) : super(key: key);

  @override
  State<CategoryFilterCardUi> createState() => _CategoryFilterCardUiState();
}

class _CategoryFilterCardUiState extends State<CategoryFilterCardUi> {
  @override
  Widget build(BuildContext context) {
    if (widget.filterCommonServiceId != null &&
        widget.service.commonServiceId != widget.filterCommonServiceId) {
      return Container();
    }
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
            _buildImageStack(),
            _buildServiceInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildImageStack() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
          child: AspectRatio(
            aspectRatio: 16 / 12,
            child: Image.network(
              widget.service.imageUrl,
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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              widget.service.commonServiceName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontFamily: 'Serif',
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildServiceInfo() {
    return ClipRRect(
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
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildServiceNameAndReviewCount(),
              const SizedBox(height: 8),
              const Divider(
                color: Colors.white,
                height: 4,
              ),
              _buildRatings(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceNameAndReviewCount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            widget.service.serviceName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
              color: Colors.white,
            ),
          ),
        ),
        Text(
          "Based on ${widget.service.reviewCount} reviews",
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif',
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildRatings() {
    return Row(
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
          rating: widget.service.ratingCount,
          star: Colors.amberAccent,
          size: 24,
        ),
      ],
    );
  }

  void navigateToServiceDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ServiceDetailsPage(service: widget.service, uuid: widget.uuid),
      ),
    );
  }
}
