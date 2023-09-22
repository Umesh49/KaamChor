import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'constant/appbar.dart';
import 'constant/color.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({Key? key}) : super(key: key);

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  final DateTime _selectedDate = DateTime.now();
  String selectedTimeSlot = "";
  int selectedDateIndex = 0;
  TextEditingController addressController = TextEditingController();
  String currentAddress = '123 Main St, City, State, 12345';

  void updateAddress(String newAddress) {
    setState(() {
      currentAddress = newAddress;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        title: Text(
          "Schedule Service",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        leading: buildBackButton(context),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            _buildSectionTitle(
                "When do you prefer to schedule your service?", 20),
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            _buildDateSelection(),
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            _buildSectionTitle(
                "What time would you prefer the service provider to arrive?",
                18),
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            Column(
              children: [
                _buildTimeSlotRow(['7:00 - 10:00', '10:00 - 13:00']),
                _buildTimeSlotRow(['13:00 - 16:00', '16:00 - 19:00']),
                _buildTimeSlotRow(['19:00 - 22:00', '22:00 - 1:00']),
              ],
            ),
            const Divider(
              height: 2,
              thickness: 2,
              color: Colors.black,
            ),
            AddressCard(
              initialAddress: currentAddress,
              onSave: updateAddress,
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: bottomCheckout(),
    );
  }

  Widget _buildSectionTitle(String title, double fontSize) {
    return Container(
      color: Colors.teal,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: fontSize,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildDateSelection() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 15,
        itemBuilder: (context, index) {
          final currentDate = _selectedDate.add(Duration(days: index));
          final dateText = DateFormat('dd').format(currentDate);
          final monthText = DateFormat('MMM').format(currentDate);
          final dayText = DateFormat('E').format(currentDate);
          final isSelected = index == selectedDateIndex;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedDateIndex = index;
              });
            },
            child: Container(
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color:
                    isSelected ? const Color(0xFFDCF3EB) : Colors.transparent,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                children: [
                  Text(
                    dateText,
                    style: TextStyle(
                      fontFamily: 'Serif',
                      color: isSelected ? Colors.teal[400] : Colors.black,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    monthText,
                    style: TextStyle(
                      fontFamily: 'Serif',
                      color: isSelected ? Colors.teal[400] : Colors.black,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    dayText,
                    style: TextStyle(
                      fontFamily: 'Serif',
                      color: isSelected ? Colors.teal[400] : Colors.black,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTimeSlotRow(List<String> timeSlots) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: timeSlots.map((timeSlot) {
        final isSelected = timeSlot == selectedTimeSlot;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 4),
          child: SizedBox(
            width: 180,
            height: 50,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(
                  isSelected ? const Color(0xFFDCF3EB) : Colors.white,
                ),
                shape: MaterialStateProperty.all<OutlinedBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              onPressed: () {
                setState(() {
                  selectedTimeSlot = timeSlot;
                });
                navigateToNextPage(_selectedDate, selectedTimeSlot);
              },
              child: Center(
                child: Text(
                  timeSlot,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    color: isSelected ? Colors.teal[400] : Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget bottomCheckout() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 70,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black12, Colors.teal],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        '\u20B9 300',
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        'Total amount',
                        style: TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 17,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.tealAccent, Colors.black54],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "Checkout",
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
            ),
          ),
        ],
      ),
    );
  }

  void navigateToNextPage(DateTime selectedDate, String selectedTimeSlot) {}
}

class AddressCard extends StatefulWidget {
  final String initialAddress;
  final Function(String) onSave;

  AddressCard({
    required this.initialAddress,
    required this.onSave,
  });

  @override
  State<AddressCard> createState() => _AddressCardState();
}

class _AddressCardState extends State<AddressCard> {
  TextEditingController addressController = TextEditingController();

  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    addressController.text = widget.initialAddress;
  }

  void editAddress() {
    setState(() {
      isEditing = true;
    });
  }

  void saveAddress() {
    setState(() {
      widget.onSave(addressController.text);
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Manage Address:',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              if (!isEditing)
                IconButton(
                  icon: const Icon(
                    Icons.edit,
                    color: Colors.white,
                  ),
                  onPressed: editAddress,
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 2),
          child: Card(
            elevation: 2,
            child: SizedBox(
              width: double.infinity,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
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
                      Text(
                        widget.initialAddress,
                        style: const TextStyle(
                          fontFamily: 'Serif',
                          fontSize: 16.0,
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
