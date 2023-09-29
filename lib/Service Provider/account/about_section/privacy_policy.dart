import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import '../../../constant/body.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  Widget _buildSectionText(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 17,
          color: Colors.black87,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          "Privacy Policy",
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Last updated: 26-09-2023",
              style: bodyTitleStyle,
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "This Privacy Policy outlines how KaamChor collects, uses, and safeguards your personal information when you use our service.",
                style: bodyTextStyle,
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "By accessing or using our Service, you agree to the practices described in this Privacy Policy. If you do not agree with our practices, please refrain from using our Service.",
                style: bodyTextStyle,
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            _buildSectionTitle("1. Information We Collect"),
            _buildSectionText(
              "We may collect the following types of information:",
            ),
            _buildSectionText(
              "- Personal Information: When you use our Service, we may collect personal information such as your name, email address, phone number, and location.",
            ),
            _buildSectionText(
              "- Usage Data: We may automatically collect data about your interactions with our app, including the features you use, the actions you take, and device information.",
            ),
            _buildSectionTitle("2. How We Use Your Information"),
            _buildSectionText(
              "We use the collected information for various purposes, including but not limited to:",
            ),
            _buildSectionText("- Providing and maintaining the Service."),
            _buildSectionText("- Personalizing your user experience."),
            _buildSectionText(
                "- Communicating with you, including responding to your inquiries and requests."),
            _buildSectionText("- Analyzing app usage to improve our services."),
            _buildSectionText(
                "- Sending you important updates, notifications, and promotional materials."),
            _buildSectionTitle("3. Sharing Your Information"),
            _buildSectionText(
              "We may share your information with third parties under the following circumstances:",
            ),
            _buildSectionText(
                "- When it's necessary to provide the Service or fulfill a request you make."),
            _buildSectionText(
                "- To comply with legal obligations or protect our rights, privacy, safety, or property."),
            _buildSectionText(
                "- With trusted service providers who help us operate the Service."),
            _buildSectionText(
                "- In connection with business transfers or changes in ownership."),
            _buildSectionTitle("4. Security"),
            _buildSectionText(
              "We take reasonable precautions to protect your information; however, no method of data transmission over the internet is entirely secure. We cannot guarantee the absolute security of your data.",
            ),
            _buildSectionTitle("5. Changes to This Privacy Policy"),
            _buildSectionText(
              "We may update this Privacy Policy periodically to reflect changes to our practices. Any revisions will be posted on this page with an updated 'last updated' date.",
            ),
            _buildSectionTitle("6. Contact Us"),
            _buildSectionText(
              "If you have any questions, concerns, or requests related to this Privacy Policy, please contact us at umesh24703@gmail.com.",
            ),
            _buildSectionText(
              "Please remember that this is a simplified template and should not replace legal advice. Consult with a legal professional to ensure that your privacy policy complies with applicable laws and regulations specific to your location and app's services.",
            ),
          ],
        ),
      ),
    );
  }
}
