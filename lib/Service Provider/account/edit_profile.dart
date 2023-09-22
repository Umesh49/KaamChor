import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';

import 'lang_skill.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({Key? key}) : super(key: key);

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController roomNoController = TextEditingController();
  final TextEditingController societyNameController = TextEditingController();
  final TextEditingController roadNameController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();
  TextEditingController aboutController = TextEditingController();

  String selectedCountry = 'Select';
  String selectedState = 'Select';
  String selectedCity = 'Select';

  Map<String, List<String>> countryData = {
    'India': ['Maharashtra', 'Tamil Nadu', 'Gujarat'],
    'US': ['New York', 'California', 'Texas'],
    'Germany': ['Berlin', 'Munich', 'Hamburg'],
  };

  Map<String, List<String>> stateData = {
    'Maharashtra': ['Mumbai', 'Pune', 'Nagpur', 'Thane', 'Nashik'],
    'Tamil Nadu': [
      'Chennai',
      'Coimbatore',
      'Madurai',
      'Tiruchirappalli',
      'Salem'
    ],
    'Gujarat': ['Ahmedabad', 'Surat', 'Vadodara', 'Rajkot', 'Bhavnagar'],
    'New York': [
      'New York City',
      'Buffalo',
      'Rochester',
      'Yonkers',
      'Syracuse'
    ],
    'California': [
      'Los Angeles',
      'San Diego',
      'San Jose',
      'San Francisco',
      'Fresno'
    ],
    'Texas': ['Houston', 'San Antonio', 'Dallas', 'Austin', 'Fort Worth'],
    'Berlin': [
      'Berlin City',
      'Potsdam',
      'Cottbus',
      'Frankfurt (Oder)',
      'Eberswalde'
    ],
    'Munich': [
      'Munich City',
      'Augsburg',
      'Regensburg',
      'Ingolstadt',
      'Landshut'
    ],
    'Hamburg': ['Hamburg City', 'Lübeck', 'Kiel', 'Schwerin', 'Rostock'],
  };

  List<String> countries = ['Select', 'India', 'US', 'Germany'];
  List<String> states = ['Select'];
  List<String> cities = ['Select'];

  @override
  void initState() {
    super.initState();
    selectedCountry = countries[0];
    states = [selectedState];
    cities = [selectedCity];
  }

  @override
  void dispose() {
    emailController.dispose();
    phoneNumberController.dispose();
    roomNoController.dispose();
    societyNameController.dispose();
    roadNameController.dispose();
    pincodeController.dispose();
    landmarkController.dispose();
    aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        title: Text(
          'Edit Profile',
          style: appBarTextStyle,
        ),
        centerTitle: true,
        backgroundColor: appBarColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildProfilePicture(),
              const SizedBox(height: 20.0),
              buildTextField(emailController, 'Email ID', Icons.email),
              buildTextField(
                  phoneNumberController, 'Contact Number', Icons.phone),
              buildTextField(
                  roomNoController, 'Room No and Building', Icons.home),
              buildTextField(
                  societyNameController, 'Society', Icons.location_city),
              buildTextField(
                  roadNameController, 'Road Name', Icons.location_on),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: buildTextField(landmarkController, 'Landmark', null),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: buildDropdown(
                      selectedCountry,
                      countries,
                      'Country',
                      (value) {
                        setState(() {
                          selectedCountry = value!;
                          if (selectedCountry == 'Select') {
                            states = ['Select'];
                            selectedState = 'Select';
                            cities = ['Select'];
                            selectedCity = 'Select';
                          } else {
                            states = countryData[selectedCountry]!;
                            selectedState = states[0];
                            cities = stateData[selectedState]!;
                            selectedCity = cities[0];
                          }
                        });
                      },
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: buildDropdown(
                      selectedState,
                      states,
                      'State',
                      (value) {
                        setState(() {
                          selectedState = value!;
                          if (selectedState == 'Select') {
                            cities = ['Select'];
                            selectedCity = 'Select';
                          } else {
                            cities = stateData[selectedState]!;
                            selectedCity = cities[0];
                          }
                        });
                      },
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: buildDropdown(
                      selectedCity,
                      cities,
                      'City',
                      (value) {
                        setState(() {
                          selectedCity = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              TextField(
                controller: aboutController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintStyle: const TextStyle(
                    fontFamily: 'Serif',
                  ),
                  labelText: 'About section',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
              const SizedBox(
                height: 128,
                child: Language(),
              ),
              const SizedBox(
                height: 128,
                child: Skill(),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.all(16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                child: const Text(
                  'Save Changes',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontFamily: 'Serif',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildProfilePicture() {
  return GestureDetector(
    onTap: () {},
    child: Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: editCircleColor,
              width: 3.0,
            ),
          ),
          child: const CircleAvatar(
            radius: 60.0,
            backgroundImage: AssetImage(''),
          ),
        ),
        const SizedBox(height: 10.0),
        GestureDetector(
          onTap: () {},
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
  );
}

Widget buildTextField(
  TextEditingController controller,
  String labelText,
  IconData? suffixIconData,
) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10.0),
    child: TextField(
      style: const TextStyle(
        fontFamily: 'Serif',
      ),
      controller: controller,
      decoration: InputDecoration(
        hintStyle: const TextStyle(
          fontFamily: 'Serif',
          fontSize: 10,
        ),
        labelText: labelText,
        suffixIcon: suffixIconData != null ? Icon(suffixIconData) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    ),
  );
}

Widget buildDropdown(
  String value,
  List<String> items,
  String labelText,
  Function(String?) onChanged,
) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10.0),
    child: DropdownButtonFormField<String>(
      value: value,
      onChanged: onChanged,
      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    ),
  );
}
