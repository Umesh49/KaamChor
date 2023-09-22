import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/body.dart';
import 'package:kaamchor/constant/color.dart';

class CashBalance extends StatefulWidget {
  const CashBalance({super.key});

  @override
  State<CashBalance> createState() => _CashBalanceState();
}

class _CashBalanceState extends State<CashBalance> {
  int currentPageIndex = 0;

  final List<double> cashAmounts = [
    1234567.0,
    2345678.0,
    3456789.0,
    4567890.0,
    5678901.0
  ];

  final List<List<CashEntry>> cashEntries = [
    [
      CashEntry('Munna Junaa', '10:00 AM', 100.0),
      CashEntry('Bhola Gola', '11:30 AM', 50.0),
    ],
    [
      CashEntry('Dhol Bol', '09:15 AM', 75.0),
      CashEntry('Gul BulBul', '01:45 PM', 120.0)
    ],
    [CashEntry('Jetha lal', '03:20 PM', 90.0)],
    [CashEntry('Popat lal', '02:10 PM', 60.0)],
    [
      CashEntry('Jhingur', '12:30 PM', 80.0),
      CashEntry('Nanana', '05:00 PM', 150.0),
    ],
  ];

  final List<DateTime> dates = List.generate(
    5,
    (index) => DateTime.now().subtract(Duration(days: index)),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cash Balance",
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
        centerTitle: true,
        leading: buildBackButton(context),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: 16),
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            color: Colors.teal, // Teal background color
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Cash Earned: \n ₹${cashAmounts[currentPageIndex].toStringAsFixed(2)}',
                  style: balanceTitleStyle,
                ),
                ClipOval(
                  child: ElevatedButton(
                    onPressed: () {}, // Add functionality here
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.teal,
                      backgroundColor: Colors.white, // Teal button text color
                      shape: CircleBorder(
                        side: BorderSide(style: BorderStyle.solid),
                      ),
                      minimumSize:
                          Size(120, 120), // Adjust the button size as needed
                    ),
                    child: const Text(
                      'Withdraw', // Customize button text
                      style: boldTextStyle,
                    ),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              height: 50,
              width: 485,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dates.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: ElevatedButton(
                      onPressed: () => setState(() => currentPageIndex = index),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: currentPageIndex == index
                            ? balanceTitleTextColor
                            : Colors.grey,
                      ),
                      child: Text(
                        DateFormat('dd MMM').format(dates[index]),
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'Serif',
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cashEntries[currentPageIndex].length,
              itemBuilder: (context, index) {
                final entry = cashEntries[currentPageIndex][index];
                return Card(
                  elevation: 4.0,
                  margin:
                      const EdgeInsets.symmetric(vertical: 4.0, horizontal: 12),
                  child: ListTile(
                    title: Text(
                      'Customer: ${entry.customerName}',
                      style: notiTitleTextStyle,
                    ),
                    subtitle: Text(
                      'Time: ${entry.time}',
                      style: notiSubTitleTextStyle,
                    ),
                    trailing: Text(
                      '₹${entry.amount.toStringAsFixed(2)}',
                      style: balanceAmountStyle,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CashEntry {
  final String customerName;
  final String time;
  final double amount;

  CashEntry(this.customerName, this.time, this.amount);
}
