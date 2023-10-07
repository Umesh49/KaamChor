import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';

import '../../../api/fetch_services.dart';
import '../../../constant/color.dart';
import '../../../model/ServiceModel.dart';
import '../cards_ui/services_card.dart';

class ServicesPage extends StatefulWidget {
  final String uuid;
  const ServicesPage({super.key, required this.uuid});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  late Future<List<ServiceModel>> services;

  @override
  void initState() {
    super.initState();
    services = ServiceApi.fetchServices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        centerTitle: true,
        backgroundColor: appBarColor,
        title: Text(
          "Services",
          style: appBarTextStyle,
        ),
      ),
      body: FutureBuilder<List<ServiceModel>>(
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
            return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: serviceList.length,
              itemBuilder: (BuildContext context, int index) {
                final service = serviceList[index];
                return ServiceCard(
                  service: service,
                  uuid: widget.uuid,
                );
              },
            );
          }
        },
      ),
    );
  }
}
