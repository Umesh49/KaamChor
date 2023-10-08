import 'package:flutter/material.dart';

class ScheduleAddressCard extends StatefulWidget {
  final String initialAddress;
  final Function(String) onSave;

  const ScheduleAddressCard({
    Key? key,
    required this.initialAddress,
    required this.onSave,
  }) : super(key: key);

  @override
  State<ScheduleAddressCard> createState() => _ScheduleAddressCardState();
}

class _ScheduleAddressCardState extends State<ScheduleAddressCard> {
  TextEditingController addressController = TextEditingController();
  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    addressController.text = widget.initialAddress;
  }

  void toggleEdit() {
    setState(() {
      isEditing = true;
    });
  }

  void saveAddress() {
    final newAddress = addressController.text;
    widget.onSave(newAddress);
    setState(() {
      isEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Colors.teal,
          child: const Padding(
            padding: EdgeInsets.all(10.0),
            child: Text(
              'Manage Address:',
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2),
          child: Card(
            elevation: 2,
            child: SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    if (isEditing)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: addressController,
                            decoration: InputDecoration(
                              labelText: 'Address',
                              labelStyle: const TextStyle(
                                fontFamily: 'Serif',
                                fontSize: 16,
                                color: Colors.teal,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.teal,
                                ),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.teal,
                                ),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          ElevatedButton(
                            onPressed: saveAddress,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "Save",
                                style: TextStyle(
                                  fontFamily: 'Serif',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      GestureDetector(
                        onTap: toggleEdit,
                        child: Text(
                          widget.initialAddress.isNotEmpty
                              ? widget.initialAddress
                              : 'Click to edit',
                          style: TextStyle(
                            fontFamily: 'Serif',
                            fontSize: 16.0,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
