import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kaamchor/constant/appbar.dart';

import '../../constant/color.dart';
import '../../model/ServiceModel.dart';
import 'filtered_cards_UI.dart';

class CategoryFilter extends StatefulWidget {
  final int categoryId;
  final String title;
  const CategoryFilter(
      {super.key, required this.categoryId, required this.title});

  @override
  State<CategoryFilter> createState() => _CategoryFilterState();
}

class _CategoryFilterState extends State<CategoryFilter> {
  late Future<List<ServiceModel>> services;

  @override
  void initState() {
    super.initState();
    services = _fetchServices(widget.categoryId);
  }

  Future<List<ServiceModel>> _fetchServices(int categoryId) async {
    const baseUrl = 'http://192.168.141.83:8000/api/services/';
    final Uri uri = Uri.parse('$baseUrl?common_service_id=$categoryId');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => ServiceModel.fromJson(json)).toList();
    } else {
      throw Exception('Server Error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: appBarColor,
        leading: buildBackButton(context),
        title: Text(
          "${widget.title} Services ",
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
                return FilteredListCards(
                  service: service,
                  filterCommonServiceId: widget.categoryId,
                );
              },
            );
          }
        },
      ),
    );
  }
}
