import 'package:flutter/material.dart';
import 'package:kaamchor/rating.dart';

class CompletionPage extends StatefulWidget {
  const CompletionPage({super.key});

  @override
  State<CompletionPage> createState() => _CompletionPageState();
}

class _CompletionPageState extends State<CompletionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Container(
              height: 400,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/vectors/1.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            const Divider(
              height: 2,
              thickness: 2,
            ),
            const ListTile(
              leading: Icon(Icons.house),
              title: Text(
                "Hair Cut Service",
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              subtitle: Text(
                "Job ID: 1212345",
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 18,
                ),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.calendar_month),
              title: Text(
                "19-March-2022  20:00",
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 18,
                ),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.location_on),
              title: Text(
                "Sewree X Road Wadala West",
                style: TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        height: 90,
        width: double.infinity,
        color: Colors.white,
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return RatingPage(
                  questionText: "Thank you",
                  extraText:
                      "How was your repair service experience with Umesh?",
                  onFeedbackSubmit: (feedback) {
                    Navigator.pop(context);
                  },
                );
              },
            );
          },
          style: ButtonStyle(
            backgroundColor:
                MaterialStateProperty.all<Color>(const Color(0xFFC0E9DB)),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
          ),
          child: Text(
            "Rate Provider",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Serif',
              fontSize: 18,
              color: Colors.teal[400],
            ),
          ),
        ),
      ),
    );
  }
}
