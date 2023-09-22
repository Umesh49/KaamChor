import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

class Review extends StatelessWidget {
  const Review({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: const Text(
          "My Review",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Serif',
          ),
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
        actions: [
          buildBell(context),
        ],
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.tealAccent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.black54),
            ),
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: 90,
                      width: 90,
                      margin: const EdgeInsets.all(6),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        image: const DecorationImage(
                          image: AssetImage("assets/images/vectors/aadhar.png"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 2, horizontal: 5.0),
                            child: Text(
                              "Cleaning Home",
                              style: TextStyle(
                                  fontFamily: 'Serif',
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          RatingBar(
                            initialRating: 4.5,
                            direction: Axis.horizontal,
                            allowHalfRating: true,
                            itemCount: 5,
                            itemSize: 18,
                            ratingWidget: RatingWidget(
                              full: const Icon(Icons.star,
                                  color: Colors.amberAccent),
                              half: const Icon(
                                Icons.star_half,
                                color: Colors.amberAccent,
                              ),
                              empty: const Icon(
                                Icons.star_border,
                                color: Colors.black12,
                              ),
                            ),
                            onRatingUpdate: (double value) {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 2, thickness: 2),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.teal[400],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  child: const Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Text(
                      "Absolutely love my haircut! Skilled hands, great attention to detail, loved free massage provided. Highly recommended!",
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Serif',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: SpeedDial(
        icon: Icons.filter_list,
        activeIcon: Icons.close,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        children: [
          SpeedDialChild(
            child: const Icon(Icons.access_time),
            backgroundColor: Colors.white,
            label: 'Pending',
            onTap: () {},
          ),
          SpeedDialChild(
            child: const Icon(Icons.check_circle),
            backgroundColor: Colors.green,
            label: 'Completed',
            onTap: () {},
          ),
          SpeedDialChild(
            child: const Icon(Icons.cancel),
            backgroundColor: Colors.red,
            label: 'Cancelled',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
