import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class TaxesPage extends StatelessWidget {
  const TaxesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final transactionData = [
      TransactionData("2023-09-28", "Customer: Senorita", 500, true),
      TransactionData("2023-09-29", "Customer: Munna Bhai", 750, true),
      TransactionData("", "Commission", 50, false),
      TransactionData("", "GST (18%)", 135, false),
    ];

    double totalAmount = 0;
    for (var data in transactionData) {
      totalAmount += data.isPositive ? data.amount : -data.amount;
    }

    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        centerTitle: true,
        title: Text(
          "Taxes",
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Transaction Details",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
                fontFamily: 'Serif',
              ),
            ),
            for (var data in transactionData)
              _buildTransactionRow(data.date, data.description, data.amount,
                  data.isPositive ? Colors.green : Colors.red),
            const Divider(),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total Amount",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                    fontFamily: 'Serif',
                  ),
                ),
                Text(
                  "₹${totalAmount.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                    fontFamily: 'Serif',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionRow(
      String date, String description, double amount, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontFamily: 'Serif',
                      ),
                    ),
                    Text(
                      date,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontFamily: 'Serif',
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "₹${amount.abs().toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 16,
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Serif',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TransactionData {
  final String date;
  final String description;
  final double amount;
  final bool isPositive;

  TransactionData(this.date, this.description, this.amount, this.isPositive);
}
