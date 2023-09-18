import 'package:flutter/material.dart';

class TermsCondition extends StatelessWidget {
  const TermsCondition({super.key});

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
          "Terms and Conditions",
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
            const Text(
              "Last updated: 26-09-2023",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.0,
              ),
            ),
            const SizedBox(height: 16.0),
            const Text(
              "Welcome to KaamChor (the 'Service'). By accessing or using the Service, you agree to be bound by these Terms and Conditions. If you disagree with any part of these terms, please do not use the Service.",
              style: TextStyle(fontSize: 16.0),
            ),
            const SizedBox(height: 16.0),
            _buildSection(
              "1. Service Availability",
              "Our service is available in select geographical areas. We may temporarily or permanently suspend the service in certain regions or during maintenance periods. Users will be notified of any such disruptions.",
            ),
            _buildSection(
              "2. User Responsibilities",
              "Users are responsible for providing accurate information when using the service. Additionally, users must adhere to our content submission guidelines and maintain appropriate conduct while using the service.",
            ),
            _buildSection(
              "3. Pricing and Payments",
              "Our service's pricing structure is outlined on our platform. Payments are securely processed through various methods, including credit cards and online payment gateways. Users are responsible for any applicable taxes or fees.",
            ),
            _buildSection(
              "4. Cancellation and Refund Policy",
              "Users may cancel service requests as outlined in our cancellation policy. Refunds will be issued in accordance with our refund policy, which considers specific circumstances.",
            ),
            _buildSection(
              "5. Intellectual Property",
              "All intellectual property related to our service, including trademarks and copyrights, are the property of KaamChor. Users are prohibited from using our intellectual property without permission.",
            ),
            _buildSection(
              "6. Dispute Resolution",
              "Any disputes between users and KaamChor will be resolved through arbitration or mediation. Users agree to adhere to the chosen dispute resolution process.",
            ),
            _buildSection(
              "7. Liability and Warranty",
              "KaamChor disclaims liability for any damages or losses incurred by users while using the service. Users accept that the service is provided 'as is' without warranties.",
            ),
            _buildSection(
              "8. Termination",
              "KaamChor may terminate user accounts or access to the service for violations of these Terms and Conditions. Users may appeal account terminations through the provided process.",
            ),
            _buildSection(
              "9. Changes to Terms and Conditions",
              "KaamChor may update these Terms and Conditions. Users will be notified of changes, and continued use of the service constitutes acceptance of the updated terms.",
            ),
            _buildSection(
              "10. Governing Law",
              "These Terms and Conditions are governed by the laws of Indian Gov. Any disputes will be resolved in the supreme courts.",
            ),
            _buildSection(
              "11. Contact Information",
              "If you have any questions, concerns, or requests related to these Terms and Conditions, please contact us at umesh24703@gmail.com.",
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildSection(String title, String content) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16.0,
        ),
      ),
      const SizedBox(height: 16.0),
      Text(
        content,
        style: const TextStyle(fontSize: 16.0),
      ),
      const SizedBox(height: 16.0),
    ],
  );
}
