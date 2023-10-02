class ServiceModel {
  final int serviceId;
  final String serviceName;
  final int duration;
  final String price;
  final String description;
  final String imageUrl;
  final int commonServiceId;
  final String commonServiceName;
  final double rating;

  ServiceModel({
    required this.serviceId,
    required this.serviceName,
    required this.duration,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.commonServiceId,
    required this.commonServiceName,
    required this.rating,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      serviceId: json['service_id'],
      serviceName: json['service_name'],
      duration: json['duration'],
      price: json['price'].toString(),
      description: json['description'],
      imageUrl: json['image_url'],
      commonServiceId: json['common_service_id'],
      commonServiceName: json['common_service_name'],
      rating: json['rating'] ?? 0.0,
    );
  }
}
