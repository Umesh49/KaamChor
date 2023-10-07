import 'package:flutter/material.dart';
import 'package:kaamchor/api/fetch_services.dart';

import '../../../constant/appbar.dart';
import '../../../constant/color.dart';
import '../../../model/ServiceModel.dart';
import 'category_filter_cards_ui.dart';

class CategoryFilterPage extends StatefulWidget {
  final String uuid;
  final int categoryId;
  final String title;

  const CategoryFilterPage({
    Key? key,
    required this.categoryId,
    required this.title,
    required this.uuid,
  }) : super(key: key);

  @override
  State<CategoryFilterPage> createState() => _CategoryFilterPageState();
}

class _CategoryFilterPageState extends State<CategoryFilterPage> {
  late Future<List<ServiceModel>> services;

  @override
  void initState() {
    super.initState();
    services = CategoryApi.fetchServicesByCategory(widget.categoryId);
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
                return CategoryFilterCardUi(
                  uuid: widget.uuid,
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
