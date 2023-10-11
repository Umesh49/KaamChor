import 'dart:convert';
import 'dart:io';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:kaamchor/Service%20Provider/job_apply/service_offered.dart';
import 'package:kaamchor/Service%20Provider/job_apply/skills_section.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import '../../api/fetch_services.dart';
import '../../api/mainUrl.dart';
import '../../phone_fetch.dart';
import '../service_navBar.dart';
import 'language_section.dart';

class JobApplication extends StatefulWidget {
  final String userUuid;

  const JobApplication({Key? key, required this.userUuid}) : super(key: key);

  @override
  State<JobApplication> createState() => _JobApplicationState();
}

class _JobApplicationState extends State<JobApplication> {
  Map<String, dynamic> userData = {};
  List<String> selectedLanguages = [];
  List<String> selectedSkills = [];
  List<String> selectedServices = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    final userDataFetcher = UserDataFetcher();
    final fetchedData = await userDataFetcher.fetchUserData(widget.userUuid);

    setState(() {
      userData = fetchedData;
    });
  }

  Future<void> sendJobApplicationData(
    String userUuid,
    List<String> languages,
    List<String> skills,
    List<String> services,
  ) async {
    final Uri url = Uri.parse('$apiUrl/save_application_data/');

    final Map<String, dynamic> data = {
      'userUuid': userUuid,
      'languages': languages,
      'skills': skills,
      'services': services,
    };

    final response = await http.post(
      url,
      body: jsonEncode(data),
      headers: {
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      print('Data sent successfully.');
    } else {
      print('Failed to send data. Status code: ${response.statusCode}');
    }
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();

    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      _processPickedImage(File(pickedFile.path));
      _uploadImageToServer(pickedFile.path);
    }
  }

  void _processPickedImage(File pickedFile) {
    final snackBar = SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      content: AwesomeSnackbarContent(
        title: 'Image Uploaded!',
        message: 'You have successfully uploaded your profile photo.',
        contentType: ContentType.success,
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  void _uploadImageToServer(String imagePath) async {
    Dio dio = Dio();
    const String baseUrl = "$apiUrl/upload-image/";

    try {
      Response response = await dio.post(
        baseUrl,
        data: FormData.fromMap({
          "user_uuid": widget.userUuid,
          "user_type": "jobSeeker",
          "profileImage": await MultipartFile.fromFile(
            imagePath,
            filename: "user_image.jpg",
          ),
        }),
      );
      print("Upload successful. Server response: ${response.data}");
    } catch (e) {
      print("Error uploading image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    String profileImageData = "$apiUrl/${userData['profileImage'] ?? ''}";

    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          'Job Application',
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Column(
                children: [
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: editCircleColor,
                        width: 3.0,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage:
                          const AssetImage("assets/template/user.png"),
                      foregroundImage: NetworkImage(profileImageData),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  GestureDetector(
                    onTap: _pickImage,
                    child: const Text(
                      'Change Profile Photo',
                      style: TextStyle(
                        color: changeProfileTextColor,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Serif',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 100,
              child: ServicePhone(uuid: widget.userUuid),
            ),
            SizedBox(
              height: 130,
              child: Language(
                selectedLanguages: selectedLanguages,
                onSave: (selectedItems) {
                  setState(() {
                    selectedLanguages = selectedItems;
                  });
                },
              ),
            ),
            SizedBox(
              height: 130,
              child: Skills(
                selectedSkills: selectedSkills,
                onSave: (selectedItems) {
                  setState(() {
                    selectedSkills = selectedItems;
                  });
                },
              ),
            ),
            SizedBox(
              height: 130,
              child: ServiceOffered(
                selectedServices: selectedServices,
                onSave: (selectedItems) {
                  setState(() {
                    selectedServices = selectedItems;
                  });
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.transparent,
        shadowColor: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Expanded(
              child: Container(),
            ),
            Expanded(
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ElevatedButton(
                  onPressed: _checkAndProceed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                  ),
                  child: const Text(
                    'Save Data',
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Serif',
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _checkAndProceed() async {
    bool isAnyEmpty = false;
    if (selectedLanguages.isEmpty) {
      isAnyEmpty = true;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one language.'),
          backgroundColor: Colors.red,
        ),
      );
    }
    if (selectedSkills.isEmpty) {
      isAnyEmpty = true;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one skill.'),
          backgroundColor: Colors.red,
        ),
      );
    }
    if (selectedServices.isEmpty) {
      isAnyEmpty = true;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one service offered.'),
          backgroundColor: Colors.red,
        ),
      );
    }

    if (!isAnyEmpty) {
      try {
        await sendJobApplicationData(
          widget.userUuid,
          selectedLanguages,
          selectedSkills,
          selectedServices,
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Data saved successfully.'),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ServiceNavBar(
              uuid: widget.userUuid,
              userType: 'jobSeeker',
            ),
          ),
        );
      } catch (e) {
        print('Error sending data: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to send data. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
