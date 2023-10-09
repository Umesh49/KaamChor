import 'package:flutter/material.dart';
import 'package:kaamchor/Service%20Provider/account/about_section/privacy_policy.dart';
import 'package:kaamchor/Service%20Provider/account/about_section/terms_conditions.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/body.dart';
import 'package:kaamchor/constant/color.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../rating.dart';

class About extends StatefulWidget {
  const About({super.key});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  Future<void> _launchHelpline() async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: '8691847468',
    );
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          "About",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: ListView(
        children: [
          Row(
            children: [
              _buildCard(
                "T&C",
                Icons.book_outlined,
                () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const TermsCondition(),
                    ),
                  );
                },
              ),
              _buildCard(
                "Privacy",
                Icons.lock_outline,
                () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => const PrivacyPolicy(),
                    ),
                  );
                },
              ),
            ],
          ),
          Row(
            children: [
              _buildCard(
                "Help & Support",
                Icons.help_outline,
                () async {
                  String email = Uri.encodeComponent("umesh24703@gmail.com");
                  String subject = Uri.encodeComponent("Help & Support");
                  Uri mail = Uri.parse("mailto:$email?subject=$subject");
                  if (await launchUrl(mail)) {
                  } else {}
                },
              ),
              _buildCard(
                "Helpline No.",
                Icons.phone,
                () {
                  _launchHelpline();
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
        color: aboutCardColor,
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
                color: aboutIcon,
                size: 36.0,
              ),
              const SizedBox(height: 8.0),
              Text(
                title,
                style: aboutTextStyle,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
