import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'login_regis/login.dart';

class SelectionPage extends StatefulWidget {
  const SelectionPage({super.key});

  @override
  State<SelectionPage> createState() => _SelectionPageState();
}

class _SelectionPageState extends State<SelectionPage> {
  String userType = '';
  Color jobSeekerColor = const Color(0xFFE0B04D);
  Color serviceSeekerColor = const Color(0xFF50B93F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            const Text(
              "Welcome!",
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Are you in search of employment opportunities or seeking specific services?",
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              'Select your role',
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildRoleButton(
                  icon: Icons.work,
                  label: 'Job Seeker',
                  color: Provider.of<UserTypeProvider>(context).userType ==
                          'jobSeeker'
                      ? jobSeekerColor
                      : Colors.grey,
                  onPressed: () {
                    Provider.of<UserTypeProvider>(context, listen: false)
                        .setUserType('jobSeeker');
                  },
                ),
                buildRoleButton(
                  icon: Icons.business,
                  label: 'Service Seeker',
                  color: Provider.of<UserTypeProvider>(context).userType ==
                          'serviceSeeker'
                      ? serviceSeekerColor
                      : Colors.grey,
                  onPressed: () {
                    Provider.of<UserTypeProvider>(context, listen: false)
                        .setUserType('serviceSeeker');
                  },
                ),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.teal,
                minimumSize: const Size(200, 60),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRoleButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: color,
        minimumSize: const Size(150, 150),
        padding: const EdgeInsets.all(16.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 48,
            color: Colors.white,
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Serif',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class UserTypeProvider extends ChangeNotifier {
  String userType = '';

  void setUserType(String type) {
    userType = type;
    notifyListeners();
  }
}
