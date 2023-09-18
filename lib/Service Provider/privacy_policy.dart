import 'package:flutter/material.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          "Privacy Policy",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Last updated: 26-09-2023",
              style: _sectionTitleStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "This Privacy Policy outlines how KaamChor collects, uses, and safeguards your personal information when you use our service.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "By accessing or using our Service, you agree to the practices described in this Privacy Policy. If you do not agree with our practices, please refrain from using our Service.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "1. Information We Collect",
              style: _sectionTitleStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "We may collect the following types of information:",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- Personal Information: When you use our Service, we may collect personal information such as your name, email address, phone number, and location.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- Usage Data: We may automatically collect data about your interactions with our app, including the features you use, the actions you take, and device information.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "2. How We Use Your Information",
              style: _sectionTitleStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "We use the collected information for various purposes, including but not limited to:",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- Providing and maintaining the Service.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- Personalizing your user experience.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- Communicating with you, including responding to your inquiries and requests.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- Analyzing app usage to improve our services.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- Sending you important updates, notifications, and promotional materials.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "3. Sharing Your Information",
              style: _sectionTitleStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "We may share your information with third parties under the following circumstances:",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- When it's necessary to provide the Service or fulfill a request you make.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- To comply with legal obligations or protect our rights, privacy, safety, or property.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- With trusted service providers who help us operate the Service.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 8.0),
            Text(
              "- In connection with business transfers or changes in ownership.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "4. Security",
              style: _sectionTitleStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "We take reasonable precautions to protect your information; however, no method of data transmission over the internet is entirely secure. We cannot guarantee the absolute security of your data.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "5. Changes to This Privacy Policy",
              style: _sectionTitleStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "We may update this Privacy Policy periodically to reflect changes to our practices. Any revisions will be posted on this page with an updated 'last updated' date.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "6. Contact Us",
              style: _sectionTitleStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "If you have any questions, concerns, or requests related to this Privacy Policy, please contact us at umesh24703@gmail.com.",
              style: _paragraphStyle(),
            ),
            const SizedBox(height: 16.0),
            Text(
              "Please remember that this is a simplified template and should not replace legal advice. Consult with a legal professional to ensure that your privacy policy complies with applicable laws and regulations specific to your location and app's services.",
              style: _paragraphStyle(),
            ),
          ],
        ),
      ),
    );
  }
}

TextStyle _sectionTitleStyle() {
  return const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 16.0,
  );
}

TextStyle _paragraphStyle() {
  return const TextStyle(fontSize: 16.0);
}
