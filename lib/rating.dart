import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RatingPage extends StatelessWidget {
  const RatingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            const SizedBox(height: 16),
            const Text(
              "How satisfied are you with KaamChor?",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            RatingBar.builder(
              initialRating: 0,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemSize: 60,
              itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, index) {
                IconData iconData;
                switch (index) {
                  case 0:
                    iconData = Icons.sentiment_very_dissatisfied;
                    break;
                  case 1:
                    iconData = Icons.sentiment_dissatisfied;
                    break;
                  case 2:
                    iconData = Icons.sentiment_neutral;
                    break;
                  case 3:
                    iconData = Icons.sentiment_satisfied;
                    break;
                  case 4:
                    iconData = Icons.sentiment_very_satisfied;
                    break;
                  default:
                    iconData = Icons.sentiment_neutral;
                }
                return Icon(
                  iconData,
                  color: Colors.amber,
                );
              },
              onRatingUpdate: (rating) {},
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Write your feedback here...",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC0E9DB),
                  padding: const EdgeInsets.all(16.0),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.teal[400],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
