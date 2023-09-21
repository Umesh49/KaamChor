import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/body.dart';
import 'package:kaamchor/constant/color.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});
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
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Last updated: 26-09-2023",
              style: boldTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "This Privacy Policy outlines how KaamChor collects, uses, and safeguards your personal information when you use our service.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "By accessing or using our Service, you agree to the practices described in this Privacy Policy. If you do not agree with our practices, please refrain from using our Service.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "1. Information We Collect",
              style: boldTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "We may collect the following types of information:",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- Personal Information: When you use our Service, we may collect personal information such as your name, email address, phone number, and location.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- Usage Data: We may automatically collect data about your interactions with our app, including the features you use, the actions you take, and device information.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "2. How We Use Your Information",
              style: boldTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "We use the collected information for various purposes, including but not limited to:",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- Providing and maintaining the Service.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- Personalizing your user experience.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- Communicating with you, including responding to your inquiries and requests.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- Analyzing app usage to improve our services.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- Sending you important updates, notifications, and promotional materials.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "3. Sharing Your Information",
              style: boldTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "We may share your information with third parties under the following circumstances:",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- When it's necessary to provide the Service or fulfill a request you make.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- To comply with legal obligations or protect our rights, privacy, safety, or property.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- With trusted service providers who help us operate the Service.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 8.0),
            Text(
              "- In connection with business transfers or changes in ownership.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "4. Security",
              style: boldTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "We take reasonable precautions to protect your information; however, no method of data transmission over the internet is entirely secure. We cannot guarantee the absolute security of your data.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "5. Changes to This Privacy Policy",
              style: boldTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "We may update this Privacy Policy periodically to reflect changes to our practices. Any revisions will be posted on this page with an updated 'last updated' date.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "6. Contact Us",
              style: boldTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "If you have any questions, concerns, or requests related to this Privacy Policy, please contact us at umesh24703@gmail.com.",
              style: bodyTextStyle,
            ),
            SizedBox(height: 16.0),
            Text(
              "Please remember that this is a simplified template and should not replace legal advice. Consult with a legal professional to ensure that your privacy policy complies with applicable laws and regulations specific to your location and app's services.",
              style: bodyTextStyle,
            ),
          ],
        ),
      ),
    );
  }
}
