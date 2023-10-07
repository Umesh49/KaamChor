import 'package:flutter/material.dart';

import '../../../model/ServiceModel.dart';
import '../cards_ui/services_card.dart';
import '../services page/services_page.dart';

class ServiceSection extends StatelessWidget {
  final Future<List<ServiceModel>> services;
  final String uuid;

  const ServiceSection({
    Key? key,
    required this.services,
    required this.uuid,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Services",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Serif',
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ServicesPage(uuid: uuid),
                    ),
                  );
                },
                child: const Text(
                  "View all",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                  ),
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
                height: 320,
                child: GridView.builder(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: 6,
                  itemBuilder: (BuildContext context, int index) {
                    final service = serviceList[index];
                    return ServiceCard(
                      service: service,
                      uuid: uuid,
                    );
                  },
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 20 / 17,
                    crossAxisCount: 1,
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
