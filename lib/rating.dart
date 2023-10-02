import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RatingPage extends StatelessWidget {
  final String questionText;
  final String extraText;
  final Function(String feedback) onFeedbackSubmit;

  const RatingPage({
    Key? key,
    required this.questionText,
    required this.onFeedbackSubmit,
    required this.extraText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 8,
              color: Colors.tealAccent,
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              color: Colors.tealAccent,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8),
                child: Text(
                  questionText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'serif',
                  ),
                ),
              ),
            ),
            Container(
              height: 20,
              color: Colors.tealAccent,
            ),
            if (extraText.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  extraText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontFamily: 'serif',
                  ),
                ),
              ),
            const SizedBox(height: 10),
            Center(
              child: RatingBar.builder(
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
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "Write your feedback here...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 12,
                  backgroundColor: Colors.teal[400],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onPressed: () {
                  onFeedbackSubmit("User's feedback");
                  Navigator.of(context).pop();
                },
                child: const Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
                  child: Text(
                    "Submit",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontFamily: 'Serif',
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            )
          ],
        ),
      ),
    );
  }
}

class RatingGenerator extends StatelessWidget {
  final double rating;
  final double size;
  final int starCount;
  final Color star;

  const RatingGenerator({
    Key? key,
    required this.rating,
    this.size = 24.0,
    this.starCount = 5,
    required this.star,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        starCount,
        (index) {
          IconData iconData;
          Color iconColor;

          if (index < rating) {
            iconData = Icons.star;
            iconColor = star;
          } else {
            double difference = index - rating;

            if (difference < 0.25) {
              iconData = Icons.star_half;
            } else {
              iconData = Icons.star_border;
            }

            iconColor = star.withOpacity(0.6);
          }

          return Icon(
            iconData,
            size: size,
            color: iconColor,
          );
        },
      ),
    );
  }
}
