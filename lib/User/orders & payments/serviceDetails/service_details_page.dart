import 'package:flutter/material.dart';

import '../../../api/fetch_services.dart';
import '../../../api/mainUrl.dart';
import '../../../constant/body.dart';
import '../../../constant/color.dart';
import '../../../model/JobSeekerHalfData.dart';
import '../../../model/ServiceModel.dart';
import '../../home/cards_ui/popular_card.dart';
import '../schedule/schedule.dart';
import 'filtered_providers.dart';

class ServiceDetailsPage extends StatefulWidget {
  final ServiceModel service;
  final String uuid;

  const ServiceDetailsPage({
    Key? key,
    required this.service,
    required this.uuid,
  }) : super(key: key);

  @override
  State<ServiceDetailsPage> createState() => _ServiceDetailsPageState();
}

class _ServiceDetailsPageState extends State<ServiceDetailsPage> {
  bool isServiceProviderSelected = false;
  bool isBookNowClicked = false;

  Color get borderColor => isBookNowClicked && !isServiceProviderSelected
      ? Colors.red
      : Colors.transparent;

  late ServiceModel selectedServiceProvider;
  JobSeekerHalfData jobSeekerData = JobSeekerHalfData(
    name: '',
    rating: 0.0,
    jobcompleted: 0,
    profileImage: '',
    user_uuid: '',
  );

  @override
  void initState() {
    super.initState();
  }

  void _selectServiceProvider(JobSeekerHalfData selectedProvider) {
    setState(() {
      jobSeekerData = selectedProvider;
      isServiceProviderSelected = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 300,
                  child: Image.network(
                    service.imageUrl,
                    fit: BoxFit.fitHeight,
                  ),
                ),
                Positioned(
                  left: 5,
                  top: 30,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black54,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: appBarIcons,
                        size: 30,
                      ),
                    ),
                  ),
                )
              ],
            ),
            _buildServiceCard(service),
            const SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildBookNowButton(context, service),
    );
  }

  Widget _buildServiceCard(ServiceModel service) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          service.serviceName,
                          style: const TextStyle(
                            fontFamily: 'Serif',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(
                            rupee,
                            size: 25,
                            color: Colors.teal,
                          ),
                          Text(
                            service.price,
                            style: const TextStyle(
                              fontFamily: 'Serif',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(),
              _buildDurationAndRating(service),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Description:',
                    style: TextStyle(
                      fontFamily: 'Serif',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      service.description,
                      style: const TextStyle(
                        fontFamily: 'Serif',
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              isServiceProviderSelected
                  ? _buildSelectedServiceProviderInfo(jobSeekerData)
                  : _buildSelectProviderInfo(context),
              const SizedBox(height: 16),
              _buildRelatedServices(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDurationAndRating(ServiceModel service) {
    final int durationInMinutes = service.duration;
    final int hours = durationInMinutes ~/ 60;
    final int minutes = durationInMinutes % 60;
    final String formattedDuration =
        '${hours.toString().padLeft(2, '0')} : ${minutes.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.schedule,
                size: 16,
                color: Colors.teal,
              ),
              const SizedBox(width: 8),
              Text(
                'Duration: $formattedDuration',
                style: const TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.star,
                size: 16,
                color: Colors.teal,
              ),
              const SizedBox(width: 8),
              Text(
                'Rating: ${service.ratingCount}',
                style: const TextStyle(
                  fontFamily: 'Serif',
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedServiceProviderInfo(JobSeekerHalfData jobSeekerData) {
    String providerImage = ('$apiUrl/${jobSeekerData.profileImage}');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Provider's Info:",
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: borderColor, width: 2.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: const AssetImage("assets/template/user.png"),
                  foregroundImage: NetworkImage(providerImage),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      jobSeekerData.name,
                      style: const TextStyle(
                        fontFamily: 'Serif',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rating: ${jobSeekerData.rating}',
                      style: const TextStyle(
                        fontFamily: 'Serif',
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'Jobs Completed: ${jobSeekerData.jobcompleted}',
                      style: const TextStyle(
                        fontFamily: 'Serif',
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectProviderInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Provider Info:',
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ServiceProviderPage(
                  selectedServiceName: widget.service.serviceName,
                  jobSeekerData: jobSeekerData,
                  onProviderSelected: _selectServiceProvider,
                ),
              ),
            );
          },
          child: _buildProviderCardPlaceholder(),
        ),
      ],
    );
  }

  Widget _buildProviderCardPlaceholder() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borderColor, width: 2.0),
      ),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage('assets/template/user.png'),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select your provider',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Rating: N/A',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 16,
                  ),
                ),
                Text(
                  'Jobs Completed: N/A',
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRelatedServices(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Text(
          'Related Services:',
          textAlign: TextAlign.start,
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        FutureBuilder<List<ServiceModel>>(
          future: ServiceApi.fetchServices(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else if (!snapshot.hasData) {
              return const Text('No data available');
            } else {
              final List<ServiceModel> serviceList = snapshot.data!;
              return SizedBox(
                height: 250,
                child: GridView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: serviceList.length,
                  itemBuilder: (context, index) {
                    final service = serviceList[index];
                    return PopularCard(
                      service: service,
                      uuid: widget.uuid,
                    );
                  },
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 16 / 12,
                    crossAxisCount: 1,
                  ),
                ),
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildBookNowButton(BuildContext context, ServiceModel service) {
    return Container(
      width: double.infinity,
      alignment: Alignment.bottomCenter,
      child: ElevatedButton(
        onPressed: () {
          if (isServiceProviderSelected) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SchedulePage(
                  service: service,
                  jobSeekerHalfData: jobSeekerData,
                  uuid: widget.uuid,
                ),
              ),
            );
          } else {
            setState(() {
              isBookNowClicked = true;
            });
            _showBookNowDialog(context);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
        ),
        child: Container(
          height: 70,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.black12, Colors.teal],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: const Text(
            'Book Now',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'serif',
              fontSize: 20.0,
            ),
          ),
        ),
      ),
    );
  }

  void _showBookNowDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 32.0,
              ),
              SizedBox(width: 8.0),
              Text(
                'Provider Selection',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                  fontFamily: 'Serif',
                ),
              ),
            ],
          ),
          content: const Text(
            'Select a provider.',
            style: TextStyle(fontSize: 16.0, fontFamily: 'Serif'),
          ),
          actions: <Widget>[
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'OK',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
