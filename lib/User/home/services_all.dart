import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kaamchor/User/home/servicesCard.dart';
import 'package:kaamchor/constant/appbar.dart';

import '../../constant/color.dart';
import '../../model/ServiceModel.dart';

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  late Future<List<ServiceModel>> services;

  @override
  void initState() {
    super.initState();
    services = _fetchServices();
  }

  Future<List<ServiceModel>> _fetchServices() async {
    const baseUrl = 'http://192.168.141.83:8000/api/services/';
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      final List<ServiceModel> serviceList =
          data.map((json) => ServiceModel.fromJson(json)).toList();
      serviceList.shuffle();
      return serviceList;
    } else {
      throw Exception('Server Error');
    }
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
                return ServiceCard(service: service);
              },
            );
          }
        },
      ),
    );
  }
}
