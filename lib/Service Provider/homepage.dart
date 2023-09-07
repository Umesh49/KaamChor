import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class SP_HomePage extends StatefulWidget {
  @override
  State<SP_HomePage> createState() => _SP_HomePageState();
}

class _SP_HomePageState extends State<SP_HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Service Provider Home",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.teal,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(
              Icons.doorbell,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const ListTile(
              title: Text(
                "Hello, Umesh Yadav",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              subtitle: Text(
                "Welcome Back!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black54,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: CircleAvatar(
                            child: Icon(Icons.confirmation_num_sharp),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 15.0),
                          child: Text(
                            "Todays Earning",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.0),
                      child: Text(
                        "10.00 Rs",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextIcon(
                    text: "1108",
                    title: "Total Booking",
                    icon: Icons.calendar_today),
                TextIcon(
                    text: "38", title: "Total Service", icon: Icons.settings),
              ],
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextIcon(
                    text: "12345",
                    title: "Monthly Earning",
                    icon: Icons.attach_money),
                TextIcon(
                    text: "123456",
                    title: "Wallet",
                    icon: Icons.account_balance_wallet),
              ],
            ),
            Column(
              children: [
                const Text(
                  "Monthy revence in Rupees",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 10.0, horizontal: 15),
                  child: ChartWidget(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TextIcon extends StatelessWidget {
  final String text;
  final String title;
  final IconData icon;

  const TextIcon({
    required this.text,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 9),
        child: Container(
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: Colors.teal,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    text,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 23,
                      color: Colors.tealAccent,
                    ),
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(
                  icon,
                  color: Colors.teal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChartWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0),
        child: Container(
          width: 1000,
          color: Colors.teal,
          child: SfCartesianChart(
            primaryXAxis: CategoryAxis(
              majorGridLines: const MajorGridLines(width: 0),
              axisLine: AxisLine(width: 2, color: Colors.white),
              labelStyle: TextStyle(color: Colors.white),
            ),
            primaryYAxis: NumericAxis(
              numberFormat: NumberFormat.compact(),
              majorGridLines: const MajorGridLines(width: 1),
              axisLine: AxisLine(width: 2, color: Colors.white),
              labelStyle: TextStyle(color: Colors.white),
            ),
            series: <ChartSeries>[
              SplineSeries<ChartData, String>(
                dataSource: getChartData(),
                xValueMapper: (ChartData data, _) => data.month,
                yValueMapper: (ChartData data, _) => data.value,
                name: 'Value',
                color: Colors.black87,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<ChartData> getChartData() {
    return [
      ChartData('Jan', 0),
      ChartData('Feb', 2500),
      ChartData('Mar', 3500),
      ChartData('Apr', 4500),
      ChartData('May', 5500),
      ChartData('Jun', 3500),
      ChartData('Jul', 2500),
      ChartData('Aug', 0),
      ChartData('Sep', 9500),
      ChartData('Oct', 10500),
      ChartData('Nov', 11500),
      ChartData('Dec', 12500),
    ];
  }
}

class ChartData {
  final String month;
  final double value;

  ChartData(this.month, this.value);
}
