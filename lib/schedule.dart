import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({Key? key}) : super(key: key);

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  final DateTime _selectedDate = DateTime.now();
  String selectedTimeSlot = "";
  int selectedDateIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Schedule Service",
          style: TextStyle(
              fontFamily: 'Serif', fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(
            Icons.arrow_back,
          ),
        ),
      ),
      body: Column(
        children: <Widget>[
          _buildSectionTitle("When would you like your service?", 20),
          _buildDateSelection(),
          const SizedBox(height: 5),
          const Divider(height: 2, thickness: 2),
          _buildSectionTitle(
              "At what time would you like the service provider to arrive?",
              18),
          Column(
            children: [
              _buildTimeSlotRow(['7:00 - 10:00 ', '10:00 - 13:00 ']),
              _buildTimeSlotRow(['13:00 - 16:00', '16:00 - 19:00']),
              _buildTimeSlotRow(['19:00 - 22:00', '22:00 - 1:00']),
            ],
          ),
        ],
      ),
      bottomSheet: _buildBottomSheet(),
    );
  }

  Widget _buildSectionTitle(String title, double fontSize) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Serif',
          fontSize: fontSize,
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

  Widget _buildBottomSheet() {
    return Container(
      height: 80,
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              Text(
                '100 Rs',
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 17,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all<Color>(Colors.teal),
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            child: const Row(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Checkout",
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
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
