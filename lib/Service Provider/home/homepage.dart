import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../constant/appbar.dart';
import '../../constant/body.dart';
import '../../constant/color.dart';

class SpHomePage extends StatefulWidget {
  const SpHomePage({super.key});

  @override
  State<SpHomePage> createState() => _SpHomePageState();
}

class _SpHomePageState extends State<SpHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        backgroundColor: bgColor,
        title: Text(
          "Provider Home",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        actions: [
          buildBell(context),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const ListTile(
              title: Text(
                "Hello, Umesh Yadav",
                style: bodyTitleStyle,
              ),
              subtitle: Text(
                "Welcome Back!",
                style: boldTextStyle,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/todaysEarning');
                      },
                      child: const Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: CircleAvatar(
                              child: Icon(Icons.confirmation_num_sharp),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 15.0),
                            child: Text("Todays Earning", style: bodyTextStyle),
                          ),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.0),
                      child: Row(
                        children: [
                          Text("10.00", style: bodyTextStyle),
                          Icon(
                            rupee,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextIcon(
                  text: "1108",
                  title: "Total Booking",
                  icon: Icons.calendar_today,
                  onPressed: () {
                    Navigator.pushNamed(context, '/bookings');
                  },
                ),
                const TextIcon(
                  text: "38",
                  title: "Total Service",
                  icon: Icons.settings,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextIcon(
                  text: "12345",
                  title: "Monthly Wage",
                  icon: Icons.attach_money,
                  onPressed: () {
                    Navigator.pushNamed(context, '/monthlyWage');
                  },
                ),
                TextIcon(
                  text: "123456",
                  title: "Wallet History",
                  icon: Icons.account_balance_wallet,
                  onPressed: () {
                    Navigator.pushNamed(context, '/wallet');
                  },
                ),
              ],
            ),
            Column(
              children: [
                const Text(
                  "Monthly revenue in Rupees",
                  style: bodyTitleStyle,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10.0,
                    horizontal: 15,
                  ),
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
  final VoidCallback? onPressed;

  const TextIcon({
    super.key,
    required this.text,
    required this.title,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 9),
        child: GestureDetector(
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(text, style: profileNameTextStyle),
                    Text(title, style: subtitleTextStyle),
                  ],
                ),
                const Spacer(),
                CircleAvatar(
                  backgroundColor: circleColor,
                  child: Icon(
                    icon,
                    color: circleIcon,
                  ),
                ),
              ],
            ),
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
          width: 600,
          color: chartColor,
          child: SfCartesianChart(
            primaryXAxis: CategoryAxis(
              majorGridLines: const MajorGridLines(width: 0),
              axisLine: const AxisLine(width: 2, color: horizontalLineColor),
              labelStyle: const TextStyle(
                color: horizontalTextColor,
                fontFamily: 'Serif',
              ),
            ),
            primaryYAxis: NumericAxis(
              numberFormat: NumberFormat.compact(),
              majorGridLines: const MajorGridLines(width: 1),
              axisLine: const AxisLine(width: 2, color: verticalLineColor),
              labelStyle: const TextStyle(
                color: verticalTextColor,
                fontFamily: 'Serif',
              ),
            ),
            tooltipBehavior: TooltipBehavior(
              enable: true,
              tooltipPosition: TooltipPosition.pointer,
              builder: (dynamic data, dynamic point, dynamic series,
                  int pointIndex, int seriesIndex) {
                return Container(
                  decoration: BoxDecoration(
                    color: toolTipBoxColor,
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
                          color: toolTipColorDot,
                        ),
                        margin: const EdgeInsets.only(right: 8.0),
                      ),
                      Row(
                        children: [
                          Text(
                            '${data.value.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: spSubTitleColor,
                              fontFamily: 'Serif',
                            ),
                          ),
                          const Icon(
                            rupee,
                            color: spSubTitleColor,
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
                color: curveLineColor,
                markerSettings: const MarkerSettings(
                  isVisible: true,
                  color: circleMarkerColor,
                ),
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
