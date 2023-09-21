import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RatingPage extends StatelessWidget {
  final String questionText;
  final String extraText;
  final Function(String feedback) onFeedbackSubmit;

  const RatingPage({
    super.key,
    required this.questionText,
    required this.onFeedbackSubmit,
    required this.extraText,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height * 0.48;

    return Container(
      height: screenHeight,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Text(
            questionText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          extraText.isNotEmpty
              ? Text(
                  extraText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                  ),
                )
              : Container(),
          const SizedBox(height: 12),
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
          const SizedBox(height: 6),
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
          const SizedBox(height: 10),
          Container(
            height: 70,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ElevatedButton(
              style: ButtonStyle(
                elevation: MaterialStateProperty.all(12),
                backgroundColor:
                    MaterialStateProperty.all<Color>(const Color(0xFFC0E9DB)),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              child: Text(
                "Submit",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.teal[400],
                ),
              ),
              onPressed: () {
                onFeedbackSubmit("User's feedback");
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}
