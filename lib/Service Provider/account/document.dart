import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';

import '../../constant/body.dart';
import '../../constant/color.dart';

class Document extends StatelessWidget {
  const Document({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          'Document',
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: ListView(
        children: [
          _buildDocumentCard(
            'Aadhar Card',
            'assets/template/aadhar.png',
          ),
          _buildDocumentCard(
            'Pan Card',
            'assets/template/pan.png',
          ),
          _buildDocumentCard(
            'Professional Certificate',
            'assets/template/certificate.jpg',
          ),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }
}

Widget _buildDocumentCard(String title, String imagePath) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Card(
      elevation: 4,
      color: documentCardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
              width: double.infinity,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: documentTextTitle,
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    foregroundColor: documentForColor,
                    backgroundColor: documentBackColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  child: const Text(
                    'Upload',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Serif',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
