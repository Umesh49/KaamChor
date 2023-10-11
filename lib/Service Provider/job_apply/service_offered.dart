import 'package:flutter/material.dart';

import '../../api/fetch_services.dart';
import '../../model/ServiceModel.dart';
import 'checkbox_list_widget.dart';

class ServiceOffered extends StatefulWidget {
  final List<String> selectedServices;
  final Function(List<String>) onSave;

  const ServiceOffered({
    Key? key,
    required this.selectedServices,
    required this.onSave,
  }) : super(key: key);

  @override
  State<ServiceOffered> createState() => _ServiceOfferedState();
}

class _ServiceOfferedState extends State<ServiceOffered> {
  List<String> services = [];

  @override
  void initState() {
    super.initState();
    _fetchServiceNames();
  }

  Future<void> _fetchServiceNames() async {
    try {
      final List<ServiceModel> serviceModels =
          await ServiceDataList().fetchServices();
      final List<String> serviceNames =
          serviceModels.map((service) => service.serviceName).toList();

      setState(() {
        services = serviceNames;
      });
    } catch (e) {
      print('Error fetching service names: $e');
    }
  }

  void _showCheckboxList(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return CheckboxList(
          title: 'Select Services to Offer',
          options: services,
          selectedItems: widget.selectedServices,
          onSave: (selectedItems) {
            widget.onSave(selectedItems);
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Your Offered Services',
            style: TextStyle(
              fontSize: 17.0,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
          ItemList(
            items: widget.selectedServices,
            onDelete: (index) {
              setState(() {
                widget.selectedServices.removeAt(index);
              });
            },
          ),
          InkWell(
            onTap: () => _showCheckboxList(context),
            child: const Text(
              'Add Your Offered Services',
              style: TextStyle(
                color: Colors.teal,
                fontWeight: FontWeight.bold,
                fontSize: 20,
                fontFamily: 'Serif',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
