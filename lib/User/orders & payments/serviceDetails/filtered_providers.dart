import 'package:flutter/material.dart';
import 'package:kaamchor/constant/appbar.dart';
import 'package:kaamchor/constant/color.dart';
import 'package:kaamchor/rating.dart';

import '../../../api/fetch_services.dart';
import '../../../api/mainUrl.dart';
import '../../../model/JobSeekerHalfData.dart';

class ServiceProviderPage extends StatefulWidget {
  final String selectedServiceName;
  final JobSeekerHalfData jobSeekerData;
  final ValueChanged<JobSeekerHalfData> onProviderSelected;

  const ServiceProviderPage({
    Key? key,
    required this.selectedServiceName,
    required this.jobSeekerData,
    required this.onProviderSelected,
  }) : super(key: key);

  @override
  State<ServiceProviderPage> createState() => _ServiceProviderPageState();
}

class _ServiceProviderPageState extends State<ServiceProviderPage> {
  late JobSeekerHalfData currentJobSeekerData;
  final filteredApi = FilterProviderApi();
  late Future<List<JobSeekerHalfData>> futureJobSeekers =
      filteredApi.fetchFilteredJobSeekers(widget.selectedServiceName);

  @override
  void initState() {
    super.initState();
    futureJobSeekers = futureJobSeekers;
    currentJobSeekerData = widget.jobSeekerData;
    print(currentJobSeekerData);
  }

  void _goBackWithData(JobSeekerHalfData provider) {
    widget.onProviderSelected(provider);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: buildBackButton(context),
        centerTitle: true,
        backgroundColor: appBarColor,
        title: Text(
          '${widget.selectedServiceName} Providers',
          style: appBarTextStyle,
        ),
      ),
      body: FutureBuilder<List<JobSeekerHalfData>>(
        future: futureJobSeekers,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No providers available'));
          } else {
            final providersList = snapshot.data!;
            return ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: providersList.length,
              itemBuilder: (context, index) {
                final provider = providersList[index];
                return ProviderInfoCard(
                  provider: provider,
                  onTap: () {
                    setState(() {
                      currentJobSeekerData = provider;
                    });
                    _goBackWithData(currentJobSeekerData);
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}

class ProviderInfoCard extends StatelessWidget {
  final JobSeekerHalfData provider;
  final VoidCallback onTap;

  const ProviderInfoCard({
    Key? key,
    required this.provider,
    required this.onTap,
  }) : super(key: key);
  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Confirmation',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
          content: Text(
            'Are you sure you want to select ${provider.name} as your provider?',
            style: const TextStyle(
              fontSize: 18,
              fontFamily: 'Serif',
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.red),
                padding: MaterialStateProperty.all(
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
              ),
              child: const Text(
                'No',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontFamily: 'Serif',
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                onTap();
                Navigator.of(context).pop();
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.green),
                padding: MaterialStateProperty.all(
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
              ),
              child: const Text(
                'Yes',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontFamily: 'Serif',
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    String providerImage = ('$apiUrl/${provider.profileImage}');
    return GestureDetector(
      onTap: () {
        _showConfirmationDialog(context);
      },
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(5),
            leading: CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage("assets/template/user.png"),
              foregroundImage: NetworkImage(providerImage),
            ),
            title: Text(
              provider.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Serif',
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '${provider.rating}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontFamily: 'Serif',
                      ),
                    ),
                    RatingGenerator(
                      rating: provider.rating,
                      star: Colors.amberAccent,
                    )
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Job Completed: ${provider.jobcompleted}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'Serif',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
