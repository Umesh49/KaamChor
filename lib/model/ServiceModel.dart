class ServiceModel {
  final int serviceId;
  final String serviceName;
  final int duration;
  final String price;
  final String description;
  final String imageUrl;
  final int commonServiceId;
  final String commonServiceName;
  final double ratingCount;
  final int reviewCount;

  ServiceModel({
    required this.serviceId,
    required this.serviceName,
    required this.duration,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.commonServiceId,
    required this.commonServiceName,
    required this.ratingCount,
    required this.reviewCount,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      serviceId: json['service_id'] ?? 0,
      serviceName: json['service_name'] ?? '',
      duration: json['duration'] ?? 0,
      price: json['price']?.toString() ?? '0',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      commonServiceId: json['common_service_id'] ?? 0,
      commonServiceName: json['common_service_name'] ?? '',
      ratingCount: json['rating'] ?? 0.0,
      reviewCount: json['rating'] ?? 0,
    );
  }
}
