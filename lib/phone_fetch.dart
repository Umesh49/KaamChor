import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'api/fetch_services.dart';

class ServicePhone extends StatefulWidget {
  final String uuid;

  const ServicePhone({Key? key, required this.uuid}) : super(key: key);

  @override
  State<ServicePhone> createState() => _ServicePhoneState();
}

class _ServicePhoneState extends State<ServicePhone> {
  TextEditingController phoneNumberController = TextEditingController();
  String? phoneNumber;
  bool isEditable = false;

  @override
  void initState() {
    super.initState();
    _fetchPhoneNumber(widget.uuid);
  }

  Future<void> _fetchPhoneNumber(String uuid) async {
    try {
      final userDataFetcher = UserDataFetcher();
      final userData = await userDataFetcher.fetchUserData(uuid);
      final userPhoneNumber = userData['phone'];
      setState(() {
        phoneNumber = userPhoneNumber;
        phoneNumberController.text = phoneNumber ?? '';
      });
    } catch (e) {
      print('Error fetching phone number: $e');
    }
  }

  void _changePhoneNumber() {
    setState(() {
      isEditable = true;
    });
  }

  void _savePhoneNumber() {
    final newPhoneNumber = phoneNumberController.text;
    if (newPhoneNumber.length == 10) {
      setState(() {
        isEditable = false;
        phoneNumber = newPhoneNumber;
      });
    } else {
      _showValidationErrorDialog();
    }
  }

  void _showValidationErrorDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Validation Error'),
          content: const Text('Please enter a 10-digit phone number.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Primary Phone Number',
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
                color: Colors.black,
              ),
            ),
            Row(
              children: <Widget>[
                Expanded(
                  child: isEditable
                      ? TextFormField(
                          controller: phoneNumberController,
                          decoration: const InputDecoration(
                              hintText: 'Enter Valid Number'),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                          ],
                        )
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            phoneNumber ?? '',
                            style: const TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Serif',
                              color: Colors.teal,
                            ),
                          ),
                        ),
                ),
                ElevatedButton(
                  onPressed: isEditable ? _savePhoneNumber : _changePhoneNumber,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                  ),
                  child: Text(
                    isEditable
                        ? 'Save'
                        : (phoneNumber != null ? 'Change' : 'Add Number'),
                    style: const TextStyle(
                      color: Colors.black,
                      fontFamily: 'Serif',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
