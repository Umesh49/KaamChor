import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class ServiceList {
  final String name;
  final String description;
  final double price;

  ServiceList({
    required this.name,
    required this.description,
    required this.price,
  });
}

class ServiceListPage extends StatelessWidget {
  final String title;
  final List<ServiceList> services;

  const ServiceListPage({
    super.key,
    required this.title,
    required this.services,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        title: Text(
          title,
          style: appBarTextStyle,
        ),
        centerTitle: true,
        leading: buildBackButton(context),
      ),
      body: Column(
        children: <Widget>[
          const Divider(
            height: 2,
            thickness: 2,
            color: Colors.black,
          ),
          _buildSectionTitle("Services", 20),
          const Divider(
            height: 2,
            thickness: 2,
            color: Colors.black,
          ),
          _buildServiceList(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, double fontSize) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          fontFamily: 'Serif',
        ),
      ),
    );
  }

  Widget _buildServiceList() {
    return Expanded(
      child: ListView.builder(
        itemCount: services.length,
        itemBuilder: (context, index) {
          return Container();
        },
      ),
    );
  }
}
