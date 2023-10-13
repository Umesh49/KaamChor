import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:kaamchor/api/mainUrl.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class WalletHistory extends StatefulWidget {
  final String uuid;

  const WalletHistory({Key? key, required this.uuid}) : super(key: key);

  @override
  State<WalletHistory> createState() => _WalletHistoryState();
}

class _WalletHistoryState extends State<WalletHistory> {
  late Future<List<Map<String, dynamic>>?> walletHistoryFuture;

  @override
  void initState() {
    super.initState();
    walletHistoryFuture = fetchWalletHistory(widget.uuid);
  }

  Future<List<Map<String, dynamic>>?> fetchWalletHistory(String uuid) async {
    final response =
        await http.get(Uri.parse('$apiUrl/payment/${widget.uuid}'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((item) => Map<String, dynamic>.from(item)).toList();
    } else {
      print('Failed to load wallet history data');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>?>(
      future: walletHistoryFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          final walletHistoryData = snapshot.data ?? [];
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              leading: buildBackButton(context),
              title: Text(
                "Wallet History",
                style: appBarTextStyle,
              ),
              backgroundColor: appBarColor,
            ),
            body: ListView(
              children: walletHistoryData.map((historyItem) {
                final parsedDate = DateTime.parse(historyItem['date_time']);
                final formattedDate = DateFormat('dd MMM y').format(parsedDate);
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(color: Colors.grey),
                    ),
                    child: Column(
                      children: [
                        BuildRow(
                          title: historyItem['status'] == 'success'
                              ? 'Transfer'
                              : historyItem['status'] == 'failed'
                                  ? 'Failed'
                                  : 'Refunded',
                          date: formattedDate,
                          amount:
                              historyItem['amount'] ?? 'Amount not available',
                          status: historyItem['status'],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        }
      },
    );
  }
}

class BuildRow extends StatelessWidget {
  final String title;
  final String date;
  final String amount;
  final String status;

  const BuildRow({
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    Key? key,
  }) : super(key: key);

  Color getStatusColor(String status) {
    if (status == 'success') {
      return Colors.green; // Green color for success
    } else if (status == 'failed') {
      return Colors.red; // Red color for failed
    } else {
      return Colors.teal; // Teal color for other statuses
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = getStatusColor(status);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                date,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                amount,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                Icons.currency_rupee,
                color: statusColor,
                size: 24,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
