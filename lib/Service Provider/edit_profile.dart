import 'package:flutter/material.dart';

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
  final TextEditingController languageController = TextEditingController();
  final TextEditingController skillsController = TextEditingController();
  final TextEditingController aboutController = TextEditingController();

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
    languageController.dispose();
    skillsController.dispose();
    aboutController.dispose();
    super.dispose();
  }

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
          'Edit Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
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
                  labelText: 'About section',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
              const SizedBox(height: 20.0),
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
              color: Colors.teal,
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
              color: Colors.teal,
              fontWeight: FontWeight.bold,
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
      controller: controller,
      decoration: InputDecoration(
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
