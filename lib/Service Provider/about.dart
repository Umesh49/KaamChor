import 'package:flutter/material.dart';

import '../completed/rating.dart';

class About extends StatelessWidget {
  const About({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          "About",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        children: [
          Row(
            children: [
              _buildCard(
                "T&C",
                Icons.book_outlined,
                () {
                  Navigator.of(context).pushReplacementNamed('/termsPage');
                },
              ),
              _buildCard(
                "Privacy",
                Icons.lock_outline,
                () {
                  Navigator.of(context).pushReplacementNamed('/');
                },
              ),
            ],
          ),
          Row(
            children: [
              _buildCard(
                "Help & Support",
                Icons.help_outline,
                () {
                  Navigator.of(context).pushReplacementNamed('/');
                },
              ),
              _buildCard(
                "Helpline Number",
                Icons.phone,
                () {
                  Navigator.of(context).pushReplacementNamed('/');
                },
              ),
            ],
          ),
          Row(
            children: [
              _buildCard(
                "Rate the app",
                Icons.star_rate,
                () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return RatingPage(
                        questionText: "How satisfied are you with KaamChor?",
                        onFeedbackSubmit: (feedback) {},
                        extraText: '',
                      );
                    },
                  );
                },
              ),
              Expanded(
                child: Container(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _buildCard(String title, IconData icon, VoidCallback? onTap) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.all(10),
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: Colors.teal,
                size: 36.0,
              ),
              const SizedBox(height: 8.0),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.teal,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
