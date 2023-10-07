import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/JobSeekerHalfData.dart';
import '../model/ServiceModel.dart';
import '../model/ServiceSeekerModel.dart';
import 'mainUrl.dart';

class ServiceApi {
  static const baseUrl = 'http://192.168.141.83:8000/api/services/';

  static Future<List<ServiceModel>> fetchServices() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      final List<ServiceModel> serviceList =
          data.map((json) => ServiceModel.fromJson(json)).toList();
      serviceList.shuffle();
      return serviceList;
    } else {
      throw Exception('Failed to load services');
    }
  }
}

class CategoryApi {
  static Future<List<ServiceModel>> fetchServicesByCategory(
      int categoryId) async {
    const baseUrl = 'http://192.168.141.83:8000/api/services/';
    final Uri uri = Uri.parse('$baseUrl?common_service_id=$categoryId');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => ServiceModel.fromJson(json)).toList();
    } else {
      throw Exception('Server Error');
    }
  }
}

class FilterProviderApi {
  final String apiUrl;

  FilterProviderApi(this.apiUrl);

  Future<List<JobSeekerHalfData>> fetchFilteredJobSeekers(
      String selectedService) async {
    final response = await http.get(
      Uri.parse('$apiUrl/filter_provider/?selected_service=$selectedService'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonJobSeekers = jsonDecode(response.body);
      final List<JobSeekerHalfData> filteredJobSeekers =
          jsonJobSeekers.map((json) {
        return JobSeekerHalfData.fromJson(json);
      }).toList();

      return filteredJobSeekers;
    } else {
      throw Exception('Failed to load job seekers');
    }
  }
}

class ServiceSeekerDetails {
  Future<ServiceSeeker> fetchServiceSeekerDetails(String uuid) async {
    final response = await http.get(Uri.parse('$apiUrl/serviceseeker/$uuid/'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return ServiceSeeker.fromJson(data);
    } else {
      throw Exception('Failed to load service seeker');
    }
  }
}
