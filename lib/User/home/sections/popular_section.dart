import 'package:flutter/material.dart';

import '../../../model/ServiceModel.dart';
import '../cards_ui/popular_card.dart';

class PopularSection extends StatelessWidget {
  final Future<List<ServiceModel>> services;
  final String uuid;

  const PopularSection({
    Key? key,
    required this.services,
    required this.uuid,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Popular",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Serif',
                ),
              ),
            ],
          ),
        ),
        FutureBuilder<List<ServiceModel>>(
          future: services,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else if (!snapshot.hasData) {
              return const Text('No data available');
            } else {
              final List<ServiceModel> serviceList = snapshot.data!;
              return SizedBox(
                height: 800,
                child: GridView.builder(
                  physics:
                      const BouncingScrollPhysics(), // Use BouncingScrollPhysics
                  scrollDirection: Axis.vertical,
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    final service = serviceList[index];
                    return PopularCard(
                      service: service,
                      uuid: uuid,
                    );
                  },
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 20 / 27,
                    crossAxisCount: 2,
                  ),
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
