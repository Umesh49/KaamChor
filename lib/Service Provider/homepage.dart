import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class SP_HomePage extends StatefulWidget {
  @override
  State<SP_HomePage> createState() => _SP_HomePageState();
}

class _SP_HomePageState extends State<SP_HomePage> {
  static const IconData currency_rupee_outlined =
      IconData(0xf05db, fontFamily: 'MaterialIcons');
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
                      child: Row(
                        children: [
                          Text(
                            "10.00",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Icon(
                            currency_rupee_outlined,
                            color: Colors.black,
                            size: 16.0,
                          ),
                        ],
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
  static const IconData currency_rupee_outlined =
      IconData(0xf05db, fontFamily: 'MaterialIcons');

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
              axisLine: const AxisLine(width: 2, color: Colors.white),
              labelStyle: const TextStyle(color: Colors.white),
            ),
            primaryYAxis: NumericAxis(
              numberFormat: NumberFormat.compact(),
              majorGridLines: const MajorGridLines(width: 1),
              axisLine: const AxisLine(width: 2, color: Colors.white),
              labelStyle: const TextStyle(color: Colors.white),
            ),
            tooltipBehavior: TooltipBehavior(
              enable: true,
              tooltipPosition: TooltipPosition.pointer,
              builder: (dynamic data, dynamic point, dynamic series,
                  int pointIndex, int seriesIndex) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white54,
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 8.0,
                        height: 8.0,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.tealAccent,
                        ),
                        margin: const EdgeInsets.only(right: 8.0),
                      ),
                      Row(
                        children: [
                          Text(
                            '${data.value.toStringAsFixed(2)}',
                            style: const TextStyle(color: Colors.white),
                          ),
                          const Icon(
                            currency_rupee_outlined,
                            color: Colors.white,
                            size: 16.0,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            series: <ChartSeries>[
              SplineSeries<ChartData, String>(
                dataSource: getChartData(),
                xValueMapper: (ChartData data, _) => data.month,
                yValueMapper: (ChartData data, _) => data.value,
                name: 'Money',
                color: Colors.black87,
                markerSettings: const MarkerSettings(isVisible: true),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<ChartData> getChartData() {
    return [
      ChartData('Jan', 1009),
      ChartData('Feb', 21423),
      ChartData('Mar', 3276),
      ChartData('Apr', 2321),
      ChartData('May', 12764),
      ChartData('Jun', 7216),
    ];
  }
}

class ChartData {
  final String month;
  final double value;

  ChartData(this.month, this.value);
}
