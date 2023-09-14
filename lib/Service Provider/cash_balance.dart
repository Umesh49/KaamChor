import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CashBalance extends StatefulWidget {
  @override
  _CashBalanceState createState() => _CashBalanceState();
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
        title: const Text(
          "Cash Balance",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Cash Earned: ₹${cashAmounts[currentPageIndex].toStringAsFixed(2)}',
              style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
          ),
          const SizedBox(height: 20),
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
                            ? Colors.teal
                            : Colors.grey,
                      ),
                      child: Text(
                        DateFormat('dd MMM').format(dates[index]),
                        style: const TextStyle(color: Colors.white),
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
                return ListTile(
                  title: Text(
                    'Customer: ${entry.customerName}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  subtitle: Text(
                    'Time: ${entry.time}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  trailing: Text(
                    '₹${entry.amount.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 20,
                        color: Colors.teal,
                        fontWeight: FontWeight.bold),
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
