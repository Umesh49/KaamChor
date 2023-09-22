import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class EarnRewards extends StatefulWidget {
  const EarnRewards({super.key});
  @override
  State<EarnRewards> createState() => _EarnRewardsState();
}

class _EarnRewardsState extends State<EarnRewards> {
  int rewardsPoints = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          "Earn Rewards",
          style: appBarTextStyle,
        ),
        backgroundColor: appBarColor,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Card(
                color: Colors.teal,
                shape: CircleBorder(),
                elevation: 3,
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Icon(
                    Icons.star,
                    size: 80,
                    color: Colors.yellow,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Start earning rewards today!",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontFamily: 'Serif',
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Earned Rewards: $rewardsPoints points",
                style: const TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  _earnRewards();
                },
                child: const Text("Earn Rewards"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _earnRewards() {
    setState(() {
      rewardsPoints += 100;
    });

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Rewards Earned"),
          content: const Text("You have earned 100 points as a reward."),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }
}
